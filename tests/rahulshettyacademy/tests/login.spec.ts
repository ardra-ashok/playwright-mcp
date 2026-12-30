import { test, expect } from '@playwright/test';

test('login and verify iphone X product', async ({ page }) => {
  await page.goto('https://rahulshettyacademy.com/loginpagePractise/');

  await page.locator('#username').fill('rahulshettyacademy');
  await page.locator('#password').fill('Learning@830$3mK2');
  await page.locator("input[type='checkbox']").check();
  await page.locator("input[name='signin']").click();

  await expect(page).toHaveURL(
    'https://rahulshettyacademy.com/angularpractice/shop',
  );
  await expect(
    page.locator('app-card h4.card-title a').filter({ hasText: 'iphone X' }),
  ).toBeVisible();
});
