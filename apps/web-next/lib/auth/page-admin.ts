import { redirect } from "next/navigation";
import { getSession } from "./auth";
import { getAdminUserId } from "./admin";

/**
 * The visiting admin's user ID, or `null` for anyone signed in who isn't an
 * admin. Signed-out visitors are sent to sign in. Pages use it through the
 * `AdminOnly` component, which turns `null` into the not-found page.
 */
async function findPageAdmin(): Promise<string | null> {
  const session = await getSession();

  if (!session?.user) {
    redirect("/sign-in");
  }

  return getAdminUserId();
}

export { findPageAdmin };
