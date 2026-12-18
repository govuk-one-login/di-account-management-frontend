import { expect } from "@playwright/test";
import { bdd } from "./fixtures";
import { pageTitleToPath } from "./shared";

const { Then, Given } = bdd;

Given(
  "I open the {string} page in a second tab",
  async ({ secondTabPage }, pageTitle: string) => {
    await secondTabPage.goto(pageTitleToPath[pageTitle]);
  }
);

Then(
  "the second tab page title is prefixed with {string}",
  async ({ secondTabPage }, pageTitlePrefix: string) => {
    await expect(secondTabPage).toHaveTitle(
      `${pageTitlePrefix} - GOV.UK One Login`
    );
  }
);

Then("the second tab shows the sign in page", async ({ secondTabPage }) => {
  await expect(
    secondTabPage.getByText("API Simulation Tool", { exact: true })
  ).toBeVisible();
});
