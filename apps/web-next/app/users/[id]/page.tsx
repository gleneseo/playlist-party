import { Suspense } from "react";
import { AdminOnly } from "@/components/admin-only";
import { MissingPage } from "@/components/missing-page";
import { UserDetailsPanel } from "@/components/users/user-details-panel";
import { getUser } from "@/lib/queries/users";

async function UserDetails({
  params,
  adminId,
}: {
  params: Promise<{ id: string }>;
  adminId: string;
}) {
  const { id } = await params;
  const user = await getUser(id);

  if (!user) {
    return <MissingPage />;
  }

  return <UserDetailsPanel user={user} isSelf={user.id === adminId} />;
}

export default function UserPage({ params }: PageProps<"/users/[id]">) {
  return (
    <main className="mx-auto w-full max-w-2xl px-4 py-10">
      <Suspense
        fallback={<p className="text-muted-foreground">Loading user…</p>}
      >
        <div className="rounded-xl bg-card p-6 ring-1 ring-foreground/10">
          <AdminOnly>
            {(adminId) => <UserDetails params={params} adminId={adminId} />}
          </AdminOnly>
        </div>
      </Suspense>
    </main>
  );
}
