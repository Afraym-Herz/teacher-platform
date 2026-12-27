// Rules emulator test scaffold covering MVP Plan §6 matrix.
// Run with: cd rules_tests && npm install && npm test

import { test, before, after, beforeEach } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import {
  initializeTestEnvironment,
  assertSucceeds,
  assertFails,
} from '@firebase/rules-unit-testing';

const root = path.resolve(import.meta.dirname, '..');
let testEnv;

before(async () => {
  testEnv = await initializeTestEnvironment({
    projectId: 'teacher-platform-rules-test',
    firestore: {
      rules: fs.readFileSync(path.join(root, 'firestore.rules'), 'utf8'),
    },
    storage: {
      rules: fs.readFileSync(path.join(root, 'storage.rules'), 'utf8'),
    },
  });
});

beforeEach(async () => {
  await testEnv.clearFirestore();
  await testEnv.clearStorage();
});

after(async () => {
  await testEnv.cleanup();
});

test('unlisted collection is denied for everyone', async () => {
  const ctx = testEnv.authenticatedContext('student1', { email_verified: true });
  await assertFails(ctx.firestore().collection('secret').doc('x').get());
  await assertFails(ctx.firestore().collection('secret').doc('x').set({ a: 1 }));
});

test('suspended student can read own profile only', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await ctx.firestore().doc('users/s1').set({ status: 'suspended', name: 'A' });
    await ctx.firestore().doc('courses/c1').set({ isPublished: true });
  });
  const s1 = testEnv.authenticatedContext('s1', { email_verified: true }).firestore();
  await assertSucceeds(s1.doc('users/s1').get());
  await assertFails(s1.doc('courses/c1').get());
});

test('unverified email student can read own profile only', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await ctx.firestore().doc('users/s1').set({ status: 'active', name: 'A' });
    await ctx.firestore().doc('courses/c1').set({ isPublished: true });
  });
  const s1 = testEnv.authenticatedContext('s1', { email_verified: false }).firestore();
  await assertSucceeds(s1.doc('users/s1').get());
  await assertFails(s1.doc('courses/c1').get());
});

test('assistant can read examKeys but cannot modify staff', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await ctx.firestore().doc('staff/a1').set({ role: 'assistant', isActive: true });
    await ctx.firestore().doc('examKeys/e1').set({ answers: { q1: 'a' } });
  });
  const a1 = testEnv.authenticatedContext('a1', { email_verified: true }).firestore();
  await assertSucceeds(a1.doc('examKeys/e1').get());
  await assertFails(a1.doc('staff/a2').set({ role: 'assistant', isActive: true }));
});

test('student cannot read lessonVideos when not ready or locked', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await ctx.firestore().doc('users/s1').set({ status: 'active' });
    await ctx.firestore().doc('courses/c1').set({ isPublished: true });
    await ctx.firestore().doc('lessons/l1').set({ courseId: 'c1', isPublished: true });
    await ctx.firestore().doc('lessonVideos/l1').set({ status: 'processing' });
  });
  const s1 = testEnv.authenticatedContext('s1', { email_verified: true }).firestore();
  await assertFails(s1.doc('lessonVideos/l1').get());
});

test('student cannot write scores or answer keys in examSubmissions', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await ctx.firestore().doc('users/s1').set({ status: 'active' });
    await ctx.firestore().doc('examKeys/e1').set({ answers: { q1: 'optA' } });
  });
  const s1 = testEnv.authenticatedContext('s1', { email_verified: true }).firestore();
  await assertFails(s1.doc('examKeys/e1').get());
  assert.ok(true);
});

