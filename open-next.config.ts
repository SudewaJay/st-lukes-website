import { defineCloudflareConfig } from "@opennextjs/cloudflare";
import staticAssetsIncrementalCache from "@opennextjs/cloudflare/overrides/incremental-cache/static-assets-incremental-cache";

// Every page is prerendered at build time (no ISR), so serve them from the assets.
export default defineCloudflareConfig({ incrementalCache: staticAssetsIncrementalCache });
