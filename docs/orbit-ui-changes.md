# Orbit UI for POC Prototype: no change needed

Checked in POC Build Loop (app-b4fe5a0a30eb) on 10 Dec 2026, on Asian Paints · Dealer credit limit approvals and the
app's code:

- A document is listed under a gate by its **`gate_pack`** (`g1` Understand, `g2` Plan, `g3` Build, `g4` Deliver),
  not by its type. Inputs (`doc_role input`, or types such as `slack`) list under "Inputs", the rest under
  "Artifacts".
- The **`type`** only sets the card's small label: known types by name (`brd` → "BRD"), any other as readable text
  (`prototype` → "Prototype"). Plan only sorts BRD, wireframes and design system first; it does not require them.
- A file opens by its **extension**: `.html` renders as a page, `.docx` as a document.
- Gate status comes from the POC row (`gN_status`, `gN_owner_approved`), not from which documents exist.

So a POC Prototype POC shows, with no UI change:

| Gate in the UI | Shows | Written as |
|---|---|---|
| G1 · Understand — "What the client needs" | **BRD** (`.docx`) + the client sources as Inputs | `type brd`, `gate_pack g1` |
| G2 · Plan — "What we will build" | **Prototype · HTML prototype** (opens as a page) | `type prototype`, `gate_pack g2`, `.html` |
| G3 · Build | the app (preview link) | unchanged |
| G4 · Deliver | demo script, deck, demo video on the shared drive | unchanged |

Stages, statuses, activities, iterations, Slack gate messages, the owner nudge, Observability rows and feedback
tickets use the same objects and fields as POC Studio. If the backend turns out to restrict `type` or a skill field to
a fixed list, the plugin falls back once (`prototype` → `design_system`; skill → its POC Studio counterpart).

**Optional, only for wording:** a `pipeline` field on the POC row (the plugin already sends `poc_prototype` and Orbit
drops it until the field exists) if you ever want these POCs' gates to read BRD · HTML · Build · Collaterals.
