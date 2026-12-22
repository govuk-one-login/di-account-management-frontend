import AxeBuilder from "@axe-core/playwright";
import { bdd } from "./fixtures";
import { expect } from "@playwright/test";

const { Then, Given } = bdd;

const pageTitleToPath: Record<string, string> = {
  Healthcheck: "/healthcheck",
  Root: "/",
  Security: "/security",
  "Activity history": "/activity-history",
  "Your services": "/your-services",
  "Contact GOV.UK One Login": "/contact-gov-uk-one-login",
  "Services you can use with GOV.UK One Login": "/services-using-one-login",
  "Global logout confirm": "/global-logout/confirm",
  "Sign in details": "/sign-in-details",
  "Change password": "/change-password",
  "Password update confirmation": "/password-updated-confirmation",
};

Then("the page meets our accessibility standards", async ({ page }) => {
  const accessibilityScanResults = await new AxeBuilder({ page })
    .withTags(["wcag22aa"])
    .analyze();
  expect(accessibilityScanResults.violations).toEqual([]);
});

Given("I sign in as the {string} user", async ({ page }, userType: string) => {
  await page.getByRole("button", { name: userType, exact: true }).click();
  await page.waitForURL(pageTitleToPath["Your services"]);
});

Given("I go to the {string} page", async ({ page }, pageTitle: string) => {
  await page.goto(pageTitleToPath[pageTitle]);
});

Given(
  "I go to the {string} page with params {string}",
  async ({ page }, pageTitle: string, params: string) => {
    await page.goto(`${pageTitleToPath[pageTitle]}?${params}`);
  }
);

Given("I click the {string} link", async ({ page }, linkLabel: string) => {
  await page.getByRole("link", { name: linkLabel, exact: true }).click();
});

Given("I click the {string} button", async ({ page }, name: string) => {
  await page.getByRole("button", { name, exact: true }).click();
});

Given("I navigate back", async ({ page }) => {
  await page.goBack();
});

Given("the page has finished loading", async ({ page }) => {
  // eslint-disable-next-line playwright/no-networkidle
  await page.waitForLoadState("networkidle");
});

Given("I accept cookies", async ({ page }) => {
  await page
    .getByRole("button", {
      name: "Accept additional cookies",
    })
    .click();
  await page.getByRole("button", { name: "Hide this message" }).click();
});

Given(
  "I enter and submit my password {string}",
  async ({ page }, password: string) => {
    await page.getByLabel("Enter your password").fill(password);
    await page.getByRole("button", { name: "Continue" }).click();
  }
);

Given(
  "I click the detail block {string}",
  async ({ page }, detailBlockTitle: string) => {
    await page.getByText(detailBlockTitle).click();
  }
);

Then(
  "the page title is prefixed with {string}",
  async ({ page }, pageTitlePrefix: string) => {
    await expect(page).toHaveTitle(`${pageTitlePrefix} - GOV.UK One Login`);
  }
);

Then("the page title is {string}", async ({ page }, pageTitle: string) => {
  await expect(page).toHaveTitle(pageTitle);
});

Then("I am on the sign in page", async ({ page }) => {
  await expect(
    page.getByText("API Simulation Tool", { exact: true })
  ).toBeVisible();
});

Then(
  "the page contains the text {string}",
  async ({ page }, content: string) => {
    await expect(page.getByText(content)).toBeVisible();
  }
);

Then(
  "the page does not contain the text {string}",
  async ({ page }, content: string) => {
    await expect(page.getByText(content)).toBeHidden();
  }
);

Then("the page looks as expected", async ({ page }) => {
  expect(
    await page.screenshot({
      fullPage: true,
      mask: [page.locator(".contact-reference__code")],
    })
  ).toMatchSnapshot();
});

Then("the page has the {string} link", async ({ page }, content: string) => {
  await expect(
    page.getByRole("link", { name: content, exact: true })
  ).toBeVisible();
});

Then(
  "I am shown a {string} link with the href {string}",
  async ({ page }, linkText: string, expectedHref: string) => {
    const link = page.locator(`a[href="${expectedHref}"]`, {
      hasText: new RegExp(`^\\s*${linkText}\\s*$`),
    });
    await expect(link).toBeVisible();
  }
);

Then("I am shown the error {string}", async ({ page }, errorText: string) => {
  await expect(page.locator(".govuk-error-summary")).toContainText(errorText);
});
