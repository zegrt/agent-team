---
name: agent-team
description: Use for director-led work, solo or in separate team sessions. Use when asked, on "spin up <issue>" or "spin down", when WORKBOARD.md names it, or when deciding whether to split work.
---

# Agent team

- Use the director's words and exact reference as the spec. Open the linked version or live view before editing. If inaccessible: ask for access or a capture. If intent is unclear: ask which behavior or detail to match.
- Apply notes to their stated scope. Record a standing rule only if the director says it stands. Project decisions go in `DECISIONS.md`; agent memory, including automatic memory, holds only facts about the director. Propose memory writes, standing notes and decisions you inferred; write them only on a yes to that change. Label agent-added requirements `suggestion` and wait for approval before building.
- For timed work: record requested timing values. Measure in the actual target. Give the director the numbers and full-speed playback to judge feel.
- Never edit or remove a test or check to make it pass.
- Ask before irreversible or outward-facing actions, including pushing to shared branches, publishing, deleting others' work and messaging people outside the team.

## Choose a mode

- Use team mode if `WORKBOARD.md` or a brief names your role, or the director orders a team. A question such as "should we?" is not an order.
- Otherwise, work solo. If the job splits into independent parts with testable handoffs, check files, shared state and dependencies, then suggest a team with the reason.
- Until the director says yes, create no board, brief or worker. No reply or an unclear one means solo. A one-question second agent (below) is not team mode.
- On entering team mode from solo: carry `DECISIONS.md` and the three-line handoff before dispatch.
- In team mode: read [team/RULES.md](team/RULES.md) before acting. Skip the solo section.

## Solo

- Work in the real file. For several pieces or a choice about feel: put one piece there first, link it and tell the director what to play or inspect before repeating it. Finish a clear, small edit in one pass.
- Keep lasting decisions in `DECISIONS.md` beside the work, about 30 lines. Link each source. Check decisions against the live file. Move superseded entries to `DECISIONS-ARCHIVE.md`.
- If the project's instructions name another record for decisions, its decisions page is `DECISIONS.md`. Write decisions through its own tool and the handoff where it says. Create no second `DECISIONS.md`, `DECISIONS-ARCHIVE.md` or `HANDOFF.md`.
- Keep the thread while its history helps. For unrelated work or a repeated miss: return to the reference and start fresh. Leave three lines: live file and version, reference and current decision, next move or question.
- If a second agent can answer one testable question that changes the next move: give it the exact version and ask for reproducible evidence. Keep the edit in your session.

## Spin up and spin down

- `spin up <issue>`: read the issue, its handoff and `DECISIONS.md` if present, and the live file as it is now. Reply with the plan and open questions. Change nothing in the live file, repo or workers until the director says go.
- `spin up <issue> and go`: plan, then start. An open question still stops you before the edit it affects.
- `spin down`: say what changed, in live-file terms. Write the three-line handoff, in the issue or `HANDOFF.md` beside `DECISIONS.md`, only if the work continues in another thread; if that is unclear, ask. List proposed memory and inferred-decision changes, and label your own ideas `suggestion`.
- In team mode, the brief and report replace these commands.
