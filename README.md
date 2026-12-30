# Playwright MCP

Run the complete Playwright test suite in Docker with the host's Docker installation only:

```sh
docker compose run --build --rm playwright
```

The container supplies Node.js, npm dependencies, Playwright, and Chromium, Firefox, and WebKit browsers. The test suite runs with the repository's `playwright.config.ts`.

The HTML report is written to `playwright-report/` in the cloned repository. The container exits with the test suite's status.

