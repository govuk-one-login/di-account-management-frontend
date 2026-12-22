import { bdd } from "./fixtures";

const { Given } = bdd;

Given(
  "I enter and submit my new password {string}",
  async ({ page }, newPassword: string) => {
    await page.getByLabel("Enter a new password").fill(newPassword);
    await page.getByLabel("Re-type your new password").fill(newPassword);
    await page.getByRole("button", { name: "Continue" }).click();
  }
);

Given(
  "I enter and submit my new password {string} and re-typed password {string}",
  async ({ page }, newPassword: string, retypedPassword: string) => {
    await page.getByLabel("Enter a new password").fill(newPassword);
    await page.getByLabel("Re-type your new password").fill(retypedPassword);
    await page.getByRole("button", { name: "Continue" }).click();
  }
);
