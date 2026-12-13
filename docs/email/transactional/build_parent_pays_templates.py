#!/usr/bin/env python3
"""Build the parent-pays-by-default Loops templates (DECISION-0140) in the transactional design.

Writes loops/21-*.mjml ... loops/24-*.mjml and their manifest.json entries. They are
revised copies of published templates 04, 20, 11 (payer), 06 and 05, rewritten for the
parent order flow in docs/product/PARENT_PAYS_DEFAULT_PURCHASE_DESIGN_2026_11_30.md.
They are NEW files with their own Loops IDs and secrets, so the published originals
(which Production still sends) are never edited in place.

Layout helpers come from build_trial_templates.py, so every email reads as one family.
Wording is NOT APPROVED: bracketed lines are placeholders for copy David has not
decided. Rerun after editing the copy:

    python3 docs/email/transactional/build_parent_pays_templates.py

How to take these to Development is in PARENT_PAYS_EMAIL_REWORK.md (same folder).
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))

from build_trial_templates import (  # noqa: E402  (path set above)
    LOOPS, button, details, divider, document, eyebrow, heading, link_line, para, small, v, why,
)

S, A, D = v("subjects"), v("amount"), v("chargeDate")
# Parent-order builders pass the student's first name, falling back to "your student"
# (emailFirstName(..., "your student")). Every use below sits mid-sentence or after a
# label so the fallback reads correctly.
NAME = v("studentName")
TRIAL_NAME = v("studentFirstName")

REFUND_LINE = "[REFUND LINE: NOT APPROVED]"
ACCESS_TERM = "[ACCESS TERM: NOT APPROVED]"
SIGN_IN_NOTE = "Sign in with this email address and we'll email you a code."
NO_ACCOUNT = "You don't need a Cramapple account."

# (file, subject, preheader, blocks, secret, replaces)
TEMPLATES: list[tuple[str, str, str, list[str], str, list[str]]] = [
    # P2: the student asked a parent to pay. The link opens the parent review page
    # (cramapple.com/p/<code>), not Stripe, and the price or trial is decided there
    # after the parent types their own email. So this email names no amount and no trial.
    ("21-parent-review-request.mjml",
     "Your student asked you to cover AP exam prep",
     "Review the subjects and price. Nothing is charged unless you confirm.",
     [eyebrow("Request from your student"),
      heading(f"A request from {NAME} for AP exam prep"),
      para(f"Cramapple is an AP exam practice app. The subjects below were picked by {NAME}, who asked you to cover them."),
      details([("Subjects", S)]),
      button("Review the request", "reviewUrl"),
      small(f"On the next page you'll see the price and whether a 7-day free trial applies, then decide whether to go ahead. "
            f"Nothing is charged unless you confirm. This link works until {v('expiresOn')}."),
      divider(),
      why(f"Why you're getting this: {NAME} wants to use Cramapple to study for their AP class, and sent a request "
          f"to purchase to {v('parentEmail')}. If this is a surprise, ask {NAME} to confirm the request. "
          "Not expecting it? Ignore this email. Nothing is charged unless you confirm.")],
     "LOOPS_PARENT_REVIEW_REQUEST_TRANSACTIONAL_ID",
     ["04-parent-payment-request.mjml", "20-parent-trial-request.mjml"]),

    # P1 and P2, trial: the parent's written record of the day-7 charge. Same facts as
    # 11-trial-started-payer (amount, date, card, how to cancel) plus who gets access,
    # and nothing that assumes the parent has an account.
    ("22-parent-trial-started.mjml",
     "Your student's 7-day free trial has started",
     f"Nothing is charged until {D}.",
     [eyebrow("Free trial started"),
      heading(f"The free trial for {TRIAL_NAME} has started"),
      para(f"You started a 7-day free trial of {S} for {TRIAL_NAME}. You won't be charged until {D}. "
           f"If you don't cancel before then, we'll charge {A} to the card ending {v('cardLast4')}."),
      details([("Subjects", S), ("Trial ends", D), ("Card", f"Ending {v('cardLast4')}")], ("Then", A)),
      button("Cancel the free trial", "cancelUrl"),
      small(f"Canceling ends {TRIAL_NAME}'s access straight away, and nothing is charged. "
            f"{NO_ACCOUNT} Use the button above to cancel, or reply to this email."),
      small(REFUND_LINE),
      small(f"We're emailing {TRIAL_NAME} with how to sign in. You agreed to these terms when you started the trial."),
      divider(),
      link_line("Read the terms:", "Terms and Conditions", "termsUrl"),
      why("Why you're getting this: you started a Cramapple free trial for your student with this email address.")],
     "LOOPS_PARENT_TRIAL_STARTED_TRANSACTIONAL_ID",
     ["11-trial-started-payer.mjml"]),

    # P1 and P2, charged today (the student's trial is used or in use). Goes to the
    # parent beside, not instead of, the payment receipt (06).
    ("23-parent-paid-confirmation.mjml",
     "You paid for your student's AP exam prep",
     f"{S} is ready to use.",
     [eyebrow("Payment confirmed"),
      heading(f"You paid for AP exam prep for {NAME}"),
      para(f"We've added the subjects below to {NAME}'s Cramapple account and emailed them how to sign in."),
      details([("Subjects", S)], ("Paid today", A)),
      small(ACCESS_TERM),
      small(REFUND_LINE),
      link_line("Your receipt:", "View receipt", "receiptUrl"),
      small(NO_ACCOUNT),
      divider(),
      why("Why you're getting this: you paid for Cramapple for your student with this email address.")],
     "LOOPS_PARENT_PAID_CONFIRMATION_TRANSACTIONAL_ID",
     ["06-payment-receipt.mjml"]),

    # Student copy for a parent pay-now purchase. DECISION-0140 item 6: the student is
    # created unconfirmed with no Supabase invite, so this email is how they learn to
    # sign in. 05 said "Use your usual sign-in", which a brand-new student doesn't have.
    ("24-student-access-ready.mjml",
     "Your AP exam prep is ready",
     f"A parent or guardian paid for {S}.",
     [eyebrow("Access unlocked"),
      heading("Your AP exam prep is ready"),
      para("A parent or guardian paid for the subjects below. They're on your Cramapple account now, "
           "and there's nothing for you to pay."),
      details([("Subjects", S)]),
      button("Start practicing", "appUrl"),
      small(SIGN_IN_NOTE),
      divider(),
      why("You're getting this because a parent or guardian bought Cramapple access for you with this email address.")],
     "LOOPS_STUDENT_ACCESS_READY_TRANSACTIONAL_ID",
     ["05-parent-paid-access-unlocked.mjml"]),
]


def main() -> None:
    manifest_path = ROOT / "manifest.json"
    manifest = json.loads(manifest_path.read_text())
    entries = []
    for file, subject, preheader, blocks, secret, replaces in TEMPLATES:
        if not re.match(r"^\d{2}-[a-z-]+\.mjml$", file):
            raise SystemExit(f"bad filename {file}")
        doc = document(subject, preheader, blocks)
        (LOOPS / file).write_text(doc)
        variables = sorted(set(re.findall(r"\{DATA_VARIABLE:([A-Za-z0-9]+)\}", doc)))
        old = next((m for m in manifest if m["file"] == file), {})
        entries.append({
            "file": file,
            "subject": subject,
            "variables": variables,
            "status": old.get("status", "draft"),
            "transactionalId": old.get("transactionalId"),
            "secret": secret,
            "replaces": replaces,
            "wording": old.get("wording", "not approved"),
        })
    # Replace existing entries where they stand (build_trial_templates.py reorders the
    # manifest), and append only new ones, so rerunning either generator is a no-op.
    by_file = {e["file"]: e for e in entries}
    merged = [by_file.pop(m["file"], m) for m in manifest] + list(by_file.values())
    manifest_path.write_text(json.dumps(merged, indent=2) + "\n")
    print(f"wrote {len(entries)} parent-pays templates; manifest has {len(merged)} entries")


if __name__ == "__main__":
    main()
