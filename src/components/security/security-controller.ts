import { Request, Response } from "express";
import { supportGlobalLogout } from "../../config.js";
import { setOplSettings } from "../../utils/opl.js";
import { MetricUnit } from "@aws-lambda-powertools/metrics";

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
  });
}
