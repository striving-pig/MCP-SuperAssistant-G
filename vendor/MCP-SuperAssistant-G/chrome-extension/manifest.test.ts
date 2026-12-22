// Copyright (c) 2026 andrewngcanton-gif
// SPDX-License-Identifier: GPL-3.0-or-later

import assert from 'node:assert/strict';
import { test } from 'node:test';
import manifest, { buildBrowserSpecificSettings, buildHostPermissions, hasGaConfigured } from './manifest';

const envOf = (values: Record<string, string>) => (name: string) => values[name] ?? '';

test('PostHog-only builds never request the Google Analytics host', () => {
  const hasGa = hasGaConfigured(envOf({ CEB_POSTHOG_KEY: 'phc_test' }));
  assert.equal(hasGa, false);
  assert.ok(!buildHostPermissions(hasGa).includes('*://*.google-analytics.com/*'));
});

test('GA host is included only when both GA build keys are present', () => {
  assert.equal(hasGaConfigured(envOf({ CEB_GA_MEASUREMENT_ID: 'G-TEST' })), false);
  assert.equal(hasGaConfigured(envOf({ CEB_GA_API_SECRET: 'secret' })), false);

  const hasGa = hasGaConfigured(envOf({ CEB_GA_MEASUREMENT_ID: 'G-TEST', CEB_GA_API_SECRET: 'secret' }));
  assert.equal(hasGa, true);
  assert.ok(buildHostPermissions(hasGa).includes('*://*.google-analytics.com/*'));
});

test('shipped manifest uses the package version and carries no upstream admin address', () => {
  assert.equal(manifest.version_name, `v${manifest.version}`);
  assert.ok(!JSON.stringify(manifest).includes('admin@mcpsuperassistant.ai'));
});

test('Chrome builds omit browser_specific_settings entirely', () => {
  assert.deepEqual(buildBrowserSpecificSettings(false), {});
});

test('Firefox builds keep a valid project-owned gecko id without the upstream address', () => {
  const settings = buildBrowserSpecificSettings(true);
  const gecko = settings.browser_specific_settings?.gecko;
  assert.ok(gecko, 'gecko settings must be present for Firefox builds');
  assert.equal(gecko.id, 'mcp-superassistant-g@andrewngcanton-gif.github.io');
  assert.match(gecko.id, /^[^@\s]+@[^@\s]+$/);
  assert.deepEqual(gecko.data_collection_permissions.required, ['none']);
  assert.ok(!JSON.stringify(settings).includes('mcpsuperassistant.ai'));
});
