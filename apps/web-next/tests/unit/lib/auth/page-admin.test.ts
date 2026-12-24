import { beforeEach, describe, expect, it, vi } from "vitest";

const getSession = vi.fn();
const getAdminUserId = vi.fn();
const redirect = vi.fn((path: string) => {
  throw new Error(`redirect:${path}`);
});

vi.mock("@/lib/auth/auth", () => ({ getSession }));
vi.mock("@/lib/auth/admin", () => ({ getAdminUserId }));
vi.mock("next/navigation", () => ({ redirect }));

describe("findPageAdmin", () => {
  beforeEach(() => {
    getSession.mockReset();
    getAdminUserId.mockReset();
    redirect.mockClear();
  });

  it("should send a signed-out visitor to sign in", async () => {
    getSession.mockResolvedValue(null);
    const { findPageAdmin } = await import("@/lib/auth/page-admin");

    await expect(findPageAdmin()).rejects.toThrow("redirect:/sign-in");
    expect(getAdminUserId).not.toHaveBeenCalled();
  });

  it("should return null for a signed-in non-admin", async () => {
    getSession.mockResolvedValue({ user: { id: "u1" } });
    getAdminUserId.mockResolvedValue(null);
    const { findPageAdmin } = await import("@/lib/auth/page-admin");

    expect(await findPageAdmin()).toBeNull();
    expect(redirect).not.toHaveBeenCalled();
  });

  it("should return the admin's ID", async () => {
    getSession.mockResolvedValue({ user: { id: "u1" } });
    getAdminUserId.mockResolvedValue("u1");
    const { findPageAdmin } = await import("@/lib/auth/page-admin");

    expect(await findPageAdmin()).toBe("u1");
    expect(redirect).not.toHaveBeenCalled();
  });
});
