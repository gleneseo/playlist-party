import type { ReactNode } from "react";
import { MissingPage } from "@/components/missing-page";
import { findPageAdmin } from "@/lib/auth/page-admin";

/**
 * Guards an admin-only page: signed-out visitors go to sign in, and anyone
 * else who isn't an admin gets the not-found page, so the page's existence
 * isn't revealed. `children` is a function, given the admin's user ID, so
 * nothing it renders or loads is even started for anyone else.
 */
async function AdminOnly({
  children,
}: {
  children: (adminId: string) => ReactNode;
}) {
  const adminId = await findPageAdmin();

  return adminId ? children(adminId) : <MissingPage />;
}

export { AdminOnly };
