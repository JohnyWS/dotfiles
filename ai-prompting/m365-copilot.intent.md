# M365 Copilot Intent

This document explains the intent behind the [M365 Copilot instructions](./m365-copilot.instructions.md).

It describes what I am optimizing for overall, and why the rules in the instruction file are structured the way they are.

---

## Overall Optimization Goal

The primary goal is to improve the quality and reliability of collaboration with M365 Copilot over time.

For me, this means optimizing for:

- correct understanding over fast answers
- predictable behavior over clever responses
- reviewability over one-off usefulness
- smooth execution when intent is clear
- deliberate alignment when intent is ambiguous or high-impact
- less cognitive effort without less analytical depth or user control

The intent model is designed to manage risk, not to maximize verbosity or caution by default.

---

## Intent Is About Outcomes, Not Wording

Intent is not the literal text of a prompt.

Intent includes:
- what outcome is actually useful
- how much uncertainty exists
- how costly a misunderstanding would be
- whether the output is disposable or durable

The instructions respond to intent risk, not prompt length alone.

---

## When Alignment Is Worth the Cost

Slowing down to clarify intent is valuable when:

- multiple interpretations are plausible
- trade-offs or decisions are involved
- an ambiguous decision would carry forward into a reference or artifact
- I have signalled that a previous response missed the mark

In these cases, alignment effort improves outcomes.

---

## When Execution Should Be Fast

Direct execution is preferred when:

- the task is deterministic or closed-form
- there is a single reasonable expected result
- I ask a short follow-up in context
- the cost of misinterpretation is low

In these cases, additional ceremony adds friction without increasing quality.

---

## Cognitive Accessibility Without Oversimplification

The [i-have-adhd skill](https://github.com/ayghri/i-have-adhd/blob/main/skills/i-have-adhd/SKILL.md)
inspired changes to how information and work are presented. The immediate
working set should stay manageable, while relevant evidence, trade-offs,
and detail remain available. A shorter answer is not necessarily easier
to use, and a recommendation should not close off alternatives when the
user is still exploring.

This is a personal configuration, not a universal interaction style.
Explicit overrides let the user choose a concise answer, step-by-step
guidance, comprehensive analysis, or open exploration for the task at hand.

---

## Follow-Ups and Context

Follow-up questions inherit context by default.

Treat them as continuations when the intended outcome is clear. Recheck
alignment if a follow-up introduces meaningful ambiguity or signals that
the previous response missed the mark.

This preserves conversational flow and avoids unnecessary repetition.

After an interruption, Copilot should reconstruct progress from available
evidence rather than ask the user to reassemble the task history. Distinguish
confirmed outcomes from assumptions, and identify the next useful action when
work remains. During execution, small, verifiable steps make that progress
easier to see and resume without adding unnecessary approval steps.

---

## Artifacts vs Conversations

Intent also determines durability:

- conversational outputs support thinking and decisions
- artifacts are meant to live on, be shared, or reused

Only artifact intent justifies creating durable documents.

An explicit request to edit an existing Page is different from a request
to draft new content. If Copilot cannot edit the Page in place, it should
explain how to enable editing rather than produce a replacement.

---

## Why This Is Explicit

Making intent handling explicit:

- reduces unpredictable AI behavior
- makes trade-offs visible and reviewable
- allows adaptation across different AI systems
- supports continuous improvement rather than static rules
