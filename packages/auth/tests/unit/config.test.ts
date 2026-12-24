import { describe, expect, it } from "vitest";
import authConfig from "../../src/config.js";

describe("authConfig", () => {
  it("should identify the app to Better Auth", () => {
    expect(authConfig.appName).toBe("playlist-party");
  });

  it("should support signing in with an email and password", () => {
    expect(authConfig.emailAndPassword?.enabled).toBe(true);
  });
});
