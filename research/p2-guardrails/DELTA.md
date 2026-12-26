# P2 — Safety Mechanisms for Self-Improving Agentic Systems

**Status:** Lit review. Delta declared 2026-06-18 (TRACKER.md); this file formalizes it per
the Paper Gate before drafting begins.

## Novel delta

Existing guardrail frameworks treat the guarded system as static. This paper addresses the
regime where the agent can modify its own reasoning, planning, or weights (recursive
self-improvement, automated AI R&D). Novel delta: a safety mechanism taxonomy anchored to
SOTA self-improvement methods — identifying which defenses survive self-modification, which
are neutralized, and what new mechanisms the self-improvement regime requires. No existing
review covers this intersection.

## Source chapters

- [Agentic Safety × Security](../../book/topics/agentic-safety-security.qmd)
- [Robustness & Security](../../book/topics/robustness-security.qmd)

## Seed literature (already in the book, ready to pull into the lit review)

From the frontier intake queue ([book/frontier/index.qmd](../../book/frontier/index.qmd)),
entered 2026-07-18, both tagged to the "Self-accelerating capability" / agentic-attack-surface
concepts this paper sits on:

- **@narisetty2026outofband** — independent adaptive-attack test of out-of-band, deterministic
  enforcement (CaMeL/FIDES/Progent-style); cuts attack success sharply on AgentDojo against a
  *static* policy. The open question this paper exists to answer: does that boundary still
  hold once the agent can rewrite the policy that produced its own actions? (See the
  frontier chapter's "Distilled: out-of-band enforcement under self-modification" section and
  figure — directly reusable as this paper's framing device.)
- **@metr2026riskreport** — METR's multi-lab pilot (Anthropic, Google, Meta, OpenAI): internal
  AI agents plausibly have means, motive, and opportunity for small rogue deployments, though
  not yet robust ones. First cross-lab empirical grounding for why the self-modification
  regime is no longer purely hypothetical.

## Not yet done

- Formal lit-review sweep beyond these two seed entries (stage 1 of 5).
- Mapping against the `recursive-self-improvement` repo's own paper (`paper/rsi_review/`) and
  MVP (`mvp/nanorsi_lm/`) to avoid duplicating that project's content vs. citing it as a
  primary source.
