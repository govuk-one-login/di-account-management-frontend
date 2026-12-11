import { Request, Response } from "express";
import { supportGlobalLogout } from "../../config.js";
import { setOplSettings } from "../../utils/opl.js";
import { MetricUnit } from "@aws-lambda-powertools/metrics";
import { PATH_DATA } from "../../app.constants.js";
import { UserJourney } from "../../utils/state-machine.js";

export async function securityGet(req: Request, res: Response): Promise<void> {
  req.metrics?.addMetric("securityGet", MetricUnit.Count, 1);

  setOplSettings(
    {
      contentId: "caaccf0a-1dd3-441c-af20-01925c8f9cba",
    },
    res
  );

  res.render("security/index.njk", {
    supportGlobalLogout: supportGlobalLogout(),
    deleteAccountEnterPasswordUrl: `${PATH_DATA.ENTER_PASSWORD.url}?from=security&type=${UserJourney.DeleteAccount}`,
  });
}
