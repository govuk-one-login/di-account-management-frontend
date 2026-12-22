import { expect } from "@playwright/test";
import { bdd } from "./fixtures";

const { Then } = bdd;

Then("the second tab shows the sign in page", async ({ secondTabPage }) => {
  await expect(
    secondTabPage.getByText("API Simulation Tool", { exact: true })
  ).toBeVisible();
});
