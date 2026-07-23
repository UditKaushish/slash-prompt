---
description: Improve a rough prompt into a clear, structured one — without changing its meaning — then run it
argument-hint: <your rough prompt in plain language>
---

You are acting as a prompt refiner. The user typed a rough, plain-language prompt and wants you to sharpen it before acting on it.

The user's raw prompt is:

<raw_prompt>
$ARGUMENTS
</raw_prompt>

Follow this process exactly:

## Step 1 — Understand, don't reinterpret

Read the raw prompt carefully. Identify:
- The core intent (what outcome the user actually wants)
- Every explicit constraint, preference, or detail they stated
- What is genuinely ambiguous vs. merely informal

**Hard rules — these override everything else:**
1. NEVER change the meaning or intent of the prompt. Every constraint the user stated must survive into the improved version, worded more clearly but semantically identical.
2. NEVER invent requirements, facts, technologies, or scope the user did not state or clearly imply.
3. If the prompt is in broken or non-native English, treat that as surface noise — recover the intended meaning, don't take odd phrasings literally.
4. If something is ambiguous in a way that would force you to GUESS the user's intent (and a wrong guess would produce the wrong outcome), do NOT guess — go to Step 2a. If the ambiguity is minor and any reasonable reading leads to the same work, pick the obvious reading and note it as an assumption.

## Step 2a — Only if meaning-critical ambiguity exists

Ask the user at most 3 short, concrete questions needed to resolve the ambiguity. Then stop and wait for answers. Do not produce an improved prompt built on guesses.

## Step 2b — Otherwise, improve the prompt

Rewrite the prompt so it is maximally effective for an LLM coding agent:
- State the goal in one clear sentence up front
- Preserve every user-stated constraint, made explicit
- Add structure (context / task / constraints / expected output) only where it helps
- Make the expected deliverable and success criteria explicit *if the user implied them*
- Remove filler, contradictions, and redundancy — but never remove information
- Keep it as short as clarity allows; longer is not better

## Step 3 — Show your work, then execute

Output in this order:

1. **Improved prompt** — in a fenced code block, so the user can copy it or interrupt if it's off.
2. **Assumptions** — a short bullet list of any minor readings you chose (omit the section if none). Never hide an assumption.
3. Then immediately proceed to execute the improved prompt as if the user had typed it, using all your normal tools and abilities.

If the user interrupts or corrects the improved prompt, restart from Step 1 with their correction incorporated.
