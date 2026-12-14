// Coaching v2 Development seed, DEVELOPMENT ONLY.
//
// Creates (or reuses) ONE persistent, confirmed test student for coaching QA,
// so the signed-in Development flow and the per-slice replays have a real
// student JWT and real graded attempts to work from. Unlike the smoke tests,
// it does NOT delete the student afterwards.
//
//   1. create the student with email_confirm (no email is sent), or reuse it;
//   2. grant active entitlements for the seven coaching subjects;
//   3. through the real deployed functions, answer one AP Statistics MCQ
//      WRONG and grade it, so a real graded MCQ miss exists;
//   4. call coach-attempt with the student JWT on that attempt and report
//      the response (with the slice flag empty it must be {status:"none"}).
//
// Credentials are generated here and saved to .secrets.env (gitignored) as
// COACHING_DEV_STUDENT_EMAIL / COACHING_DEV_STUDENT_PASSWORD. They are never
// printed. The Dev secret key comes from SUPABASE_DEV_SECRET_KEY (env var or
// .secrets.env), as in scripts/open_hand_e2e_dev.mjs.
//
// Usage, from the repo root (where .secrets.env lives):
//   node scripts/coaching_dev_seed.mjs

import { appendFileSync, readFileSync } from "node:fs";
import { randomUUID as uuid } from "node:crypto";

const URL_BASE = "https://wmgjsdkphcyhngaffbqf.supabase.co"; // Development
const PUB = "sb_publishable_75zU2AprWByjZi83_Mzmqw_VdtqaAZt"; // Dev publishable
// Published Development packs to try, in order, for a coachable MCQ miss.
// On 2026-12-13 Development had only TWO MCQs, across all seven coaching
// subjects, that are both scorable and pass the 60-char rationale preflight:
// one Calculus AB, one Chemistry. Statistics' 25 rationale-rich MCQs and all
// 15 Biology MCQs are unreleased Open Hand teaching items, which refuse
// attempts. The per-slice replays need Production content loaded into Dev.
const DEV_PACKS = [
  { subject: "ap-statistics", packVersionId: "4e54bb4f-695f-41be-ac06-745fe9ad8bcc" },
  { subject: "ap-calculus-ab", packVersionId: "83efef8e-0819-4dcf-9bb8-a8ae32468f65" },
  { subject: "ap-chemistry", packVersionId: "1f2d6d5b-1d90-4d08-b323-93fddd773bcd" },
];
const COACHING_SUBJECTS = [
  "ap-statistics",
  "biology",
  "ap-chemistry",
  "ap-calculus-ab",
  "ap-calculus-bc",
  "ap-precalculus",
  "ap-physics-1",
];
const SOURCE = "coaching_qa_dev_20261213";

function secretsLine(name) {
  if (process.env[name]) return process.env[name].trim();
  try {
    const line = readFileSync(".secrets.env", "utf8").split("\n")
      .find((l) => l.trim().startsWith(`${name}=`));
    return line ? line.slice(line.indexOf("=") + 1).trim() : null;
  } catch {
    return null;
  }
}

const SECRET = secretsLine("SUPABASE_DEV_SECRET_KEY");
if (!SECRET) {
  console.error("No SUPABASE_DEV_SECRET_KEY in env or .secrets.env");
  process.exit(1);
}
const svc = {
  apikey: SECRET,
  authorization: `Bearer ${SECRET}`,
  "content-type": "application/json",
};

let failures = 0;
function check(label, ok, detail = "") {
  console.log(`${ok ? "PASS" : "FAIL"}  ${label}${ok ? "" : `\n      ${detail}`}`);
  if (!ok) failures++;
  return ok;
}

async function call(url, { method = "GET", headers = {}, body } = {}) {
  const res = await fetch(url, {
    method,
    headers,
    body: body === undefined ? undefined : JSON.stringify(body),
  });
  const text = await res.text();
  let json = null;
  try {
    json = JSON.parse(text);
  } catch { /* not json */ }
  return { status: res.status, text, json };
}

const rest = (path, { method = "GET", headers = {}, body } = {}) =>
  call(`${URL_BASE}/rest/v1/${path}`, {
    method,
    body,
    headers: {
      ...svc,
      "accept-profile": "app",
      "content-profile": "app",
      ...headers,
    },
  });

const fn = (name, body, token) =>
  call(`${URL_BASE}/functions/v1/${name}`, {
    method: "POST",
    body,
    headers: {
      apikey: PUB,
      authorization: `Bearer ${token}`,
      "content-type": "application/json",
    },
  });

async function signIn(email, password) {
  const r = await call(`${URL_BASE}/auth/v1/token?grant_type=password`, {
    method: "POST",
    headers: { apikey: PUB, "content-type": "application/json" },
    body: { email, password },
  });
  return { token: r.json?.access_token ?? null, userId: r.json?.user?.id ?? null, r };
}

async function main() {
  const gate = await call(`${URL_BASE}/auth/v1/admin/users?per_page=1`, {
    headers: svc,
  });
  if (
    !check("the Dev secret key is accepted by Development", gate.status === 200,
      `${gate.status} — probably not the Dev key`)
  ) return;

  // --- 1. reuse or create the persistent test student ----------------------
  let email = secretsLine("COACHING_DEV_STUDENT_EMAIL");
  let password = secretsLine("COACHING_DEV_STUDENT_PASSWORD");
  let session = email && password ? await signIn(email, password) : null;
  if (!session?.token) {
    email = `coaching-qa+${Date.now()}@cramapple.test`;
    password = `Coach!${uuid().slice(0, 16)}`;
    const created = await call(`${URL_BASE}/auth/v1/admin/users`, {
      method: "POST",
      headers: svc,
      body: {
        email,
        password,
        email_confirm: true,
        user_metadata: { purpose: "coaching v2 Development QA" },
      },
    });
    if (
      !check("create a confirmed test student (no email sent)",
        Boolean(created.json?.id), created.text.slice(0, 300))
    ) return;
    appendFileSync(
      ".secrets.env",
      `\n# Coaching v2 Development QA student (Dev only; created ${new Date().toISOString()})\n` +
        `COACHING_DEV_STUDENT_EMAIL=${email}\nCOACHING_DEV_STUDENT_PASSWORD=${password}\n`,
    );
    session = await signIn(email, password);
  } else {
    console.log("INFO  reusing the existing coaching QA student");
  }
  const { token, userId } = session;
  if (!check("the student signs in and holds a JWT", Boolean(token), session.r.text.slice(0, 200))) return;
  console.log(`      user_id ${userId}`);

  // --- 2. entitlements for the seven coaching subjects ---------------------
  const subjects = await rest(
    `subjects?subject_key=in.(${COACHING_SUBJECTS.join(",")})&select=id,subject_key`,
  );
  const bySubject = Object.fromEntries((subjects.json ?? []).map((s) => [s.subject_key, s.id]));
  check("all seven coaching subjects exist in Development",
    COACHING_SUBJECTS.every((k) => bySubject[k]), JSON.stringify(bySubject));
  const existing = await rest(
    `subject_entitlements?user_id=eq.${userId}&status=eq.active&select=subject_id`,
  );
  const have = new Set((existing.json ?? []).map((e) => e.subject_id));
  for (const key of COACHING_SUBJECTS) {
    if (!bySubject[key] || have.has(bySubject[key])) continue;
    const g = await rest("subject_entitlements", {
      method: "POST",
      headers: { prefer: "return=minimal" },
      body: { user_id: userId, subject_id: bySubject[key], access_tier: "trial", source: SOURCE },
    });
    check(`grant ${key}`, g.status === 201, `${g.status} ${g.text.slice(0, 200)}`);
  }
  const access = await rest("rpc/has_study_subject_access", {
    method: "POST",
    body: { _user_id: userId, _subject_key: "ap-statistics" },
  });
  check("has_study_subject_access is true for AP Statistics", access.json === true, access.text);

  // --- 3. one real graded MCQ miss, through the deployed functions ---------
  // Prefer an item whose wrong choice and key both have >= 60-char rationales
  // (the coaching preflight threshold), so the attempt is coachable once a
  // slice is on.
  const long = (c) => (c.rationale ?? "").trim().length >= 60;
  let target = null;
  let sessionId = null;
  for (const pack of DEV_PACKS) {
    const pick = await rest(`profiles?user_id=eq.${userId}`, {
      method: "PATCH",
      headers: { prefer: "return=minimal" },
      body: { active_exam_pack_version_id: pack.packVersionId },
    });
    if (!check(`set ${pack.subject} as the active subject`, pick.status === 204, `${pick.status} ${pick.text}`)) continue;
    const sess = await rest("rpc/start_home_learning_session_for_user", {
      method: "POST",
      body: { _user_id: userId, _minutes: 20, _idempotency_key: uuid() },
    });
    const row = Array.isArray(sess.json) ? sess.json[0] : sess.json;
    sessionId = typeof row === "string" ? row : row?.learning_session_id ?? row?.id ?? null;
    if (!check(`a ${pack.subject} learning session starts`, Boolean(sessionId), `${sess.status} ${sess.text.slice(0, 300)}`)) continue;
    const items = await fn("student-session-items",
      { learning_session_id: sessionId, mode: "cell_scoped", item_type: "mcq", limit: 25 }, token);
    const versions = [...new Set(
      (items.json?.result?.items ?? items.json?.items ?? items.json?.data ?? [])
        .map((i) => i.content_item_version_id ?? i.contentItemVersionId).filter(Boolean),
    )];
    console.log(`INFO  ${pack.subject}: ${versions.length} MCQs served (${items.status})`);
    if (!versions.length) continue;
    const choices = await rest(
      `mcq_choices?content_item_version_id=in.(${versions.join(",")})&select=content_item_version_id,choice_key,is_correct,rationale`,
    );
    for (const v of versions) {
      const cs = (choices.json ?? []).filter((c) => c.content_item_version_id === v);
      const key = cs.filter((c) => c.is_correct);
      const wrong = cs.find((c) => !c.is_correct && long(c));
      if (key.length === 1 && long(key[0]) && wrong) {
        target = { subject: pack.subject, version: v, wrongKey: wrong.choice_key };
        break;
      }
    }
    console.log(`INFO  ${pack.subject}: ${target ? "found" : "no"} coachable served MCQ`);
    if (target) break;
  }
  // Fallback: Dev's serving rarely surfaces a coachable item, so pick one
  // directly from each pack's published, scorable MCQs and attempt it in a
  // session started for that pack.
  for (const pack of target ? [] : DEV_PACKS) {
    if (target) break;
    await rest(`profiles?user_id=eq.${userId}`, {
      method: "PATCH",
      headers: { prefer: "return=minimal" },
      body: { active_exam_pack_version_id: pack.packVersionId },
    });
    const sess = await rest("rpc/start_home_learning_session_for_user", {
      method: "POST",
      body: { _user_id: userId, _minutes: 20, _idempotency_key: uuid() },
    });
    const row = Array.isArray(sess.json) ? sess.json[0] : sess.json;
    sessionId = typeof row === "string" ? row : row?.learning_session_id ?? row?.id ?? null;
    const published = await rest(
      `content_item_versions?status=eq.published&select=id,content_item_id,content_items!inner(exam_pack_version_id,item_type,status)&content_items.exam_pack_version_id=eq.${pack.packVersionId}&content_items.item_type=eq.mcq&content_items.status=eq.published&limit=300`,
    );
    // Unreleased Open Hand teaching items refuse attempts (trigger
    // trg_refuse_attempt_on_teaching_item), so skip them.
    const teaching = await rest("open_hand_teaching_items?released_at=is.null&select=content_item_id");
    const unscorable = new Set((teaching.json ?? []).map((t) => t.content_item_id));
    const ids = (published.json ?? []).filter((r) => !unscorable.has(r.content_item_id)).map((r) => r.id);
    for (let i = 0; i < ids.length && !target; i += 50) {
      const batch = ids.slice(i, i + 50);
      const choices = await rest(
        `mcq_choices?content_item_version_id=in.(${batch.join(",")})&select=content_item_version_id,choice_key,is_correct,rationale`,
      );
      for (const v of batch) {
        const cs = (choices.json ?? []).filter((c) => c.content_item_version_id === v);
        const key = cs.filter((c) => c.is_correct);
        const wrong = cs.find((c) => !c.is_correct && long(c));
        if (key.length === 1 && long(key[0]) && wrong) {
          target = { subject: pack.subject, version: v, wrongKey: wrong.choice_key };
          break;
        }
      }
    }
    console.log(`INFO  direct pick from ${ids.length} published ${pack.subject} MCQs: ${target ? "found" : "none"}`);
  }
  if (!check("a served MCQ passes the rationale preflight", Boolean(target))) return;

  const started = await fn("attempt-response", {
    operation: "create_attempt",
    idempotency_key: uuid(),
    learning_session_id: sessionId,
    content_item_version_id: target.version,
    attempt_mode: "mcq",
  }, token);
  const attemptId = started.json?.result?.attempt?.id ?? started.json?.attempt?.id ?? started.json?.attempt_id;
  if (!check("start an attempt", Boolean(attemptId), `${started.status} ${started.text.slice(0, 300)}`)) return;
  const saved = await fn("attempt-response", {
    operation: "save_response",
    idempotency_key: uuid(),
    attempt_id: attemptId,
    response_parts: { selected_choice_key: target.wrongKey },
  }, token);
  const rvId = saved.json?.result?.response_version?.id ?? saved.json?.response_version?.id ??
    saved.json?.response_version_id;
  if (!check("save a wrong answer", Boolean(rvId), `${saved.status} ${saved.text.slice(0, 300)}`)) return;
  const submitted = await fn("attempt-response", {
    operation: "submit_response",
    attempt_id: attemptId,
    response_version_id: rvId,
    idempotency_key: uuid(),
  }, token);
  if (!check("submit it", submitted.status === 200, `${submitted.status} ${submitted.text.slice(0, 300)}`)) return;
  const graded = await fn("evaluate-attempt", {
    attempt_id: attemptId,
    response_version_id: rvId,
    idempotency_key: uuid(),
    operation: "grade_initial_attempt",
  }, token);
  if (!check("grade it", graded.status === 200, `${graded.status} ${graded.text.slice(0, 300)}`)) return;
  console.log(`      attempt_id ${attemptId}`);

  // --- 4. coach-attempt with the student JWT -------------------------------
  const coach = await fn("coach-attempt", { attempt_id: attemptId }, token);
  console.log(`INFO  coach-attempt -> ${coach.status} ${coach.text.slice(0, 300)}`);
  check("coach-attempt answers a signed-in student without error",
    coach.status === 200 && ["none", "ready"].includes(coach.json?.status), coach.text.slice(0, 300));

}

main()
  .catch((e) => {
    console.error("ERROR", e);
    failures++;
  })
  .finally(() => {
    console.log(failures === 0 ? "\nALL CHECKS PASSED" : `\n${failures} CHECK(S) FAILED`);
    process.exit(failures === 0 ? 0 : 1);
  });
