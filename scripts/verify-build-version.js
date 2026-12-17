#!/usr/bin/env node
/**
 * Verify that the VERSION constant of a compiled build-constants module equals the expected version.
 * The User-Agent header and the MCP server information take their version from this constant,
 * so the version fields of package.json and manifest.json alone do not prove what a build reports.
 *
 * Usage: node scripts/verify-build-version.js <expected-version> [path-to-build-constants]
 */

import { resolve } from "path";
import { pathToFileURL } from "url";

const [expectedVersion, buildConstantsPath = "dist/build-constants.js"] =
  process.argv.slice(2);
if (!expectedVersion) {
  throw new Error(
    "Usage: node scripts/verify-build-version.js <expected-version> [path-to-build-constants]",
  );
}
const { VERSION } = await import(
  pathToFileURL(resolve(buildConstantsPath)).href
);
if (VERSION !== expectedVersion) {
  throw new Error(
    `${buildConstantsPath} has VERSION ${VERSION}, expected ${expectedVersion}`,
  );
}
console.log(`${buildConstantsPath} has VERSION ${VERSION}`);
