import { describe, it, expect, vi, beforeEach, afterEach } from "vitest";
import { Request, Response } from "express";
import { securityGet } from "../security-controller.js";
import * as config from "../../../config.js";
import { PATH_DATA } from "../../../app.constants.js";
import { UserJourney } from "../../../utils/state-machine.js";

describe("security controller", () => {
  let req: Partial<Request>;
  let res: Partial<Response>;

  beforeEach(() => {
    req = { body: {}, session: { user: {} } as any, t: (k) => k };
    res = {
      render: vi.fn(),
      redirect: vi.fn(() => {}),
      locals: {},
    };
    vi.spyOn(config, "supportGlobalLogout").mockReturnValue(false);
  });

  afterEach(() => {
    vi.restoreAllMocks();
  });

  describe("securityGet", () => {
    it("should render security view with supportGlobalLogout set to false", async () => {
      await securityGet(req as Request, res as Response);

      expect(res.render).toHaveBeenCalledWith("security/index.njk", {
        supportGlobalLogout: false,
        deleteAccountEnterPasswordUrl: `${PATH_DATA.ENTER_PASSWORD.url}?from=security&type=${UserJourney.DeleteAccount}`,
      });
    });

    it("should render security view with supportGlobalLogout set to true when enabled", async () => {
      vi.spyOn(config, "supportGlobalLogout").mockReturnValue(true);

      await securityGet(req as Request, res as Response);

      expect(res.render).toHaveBeenCalledWith("security/index.njk", {
        supportGlobalLogout: true,
        deleteAccountEnterPasswordUrl: `${PATH_DATA.ENTER_PASSWORD.url}?from=security&type=${UserJourney.DeleteAccount}`,
      });
    });
  });
});
