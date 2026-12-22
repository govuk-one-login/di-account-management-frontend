import { expect } from "@playwright/test";
import { bdd } from "./fixtures";

const { Then } = bdd;

Then("there is a list of activity history items", async ({ page }) => {
  const count = await page.getByTestId("activity-history-list-item").count();
  expect(count).toBeGreaterThan(1);
});
