---
name: lamport-style
description: Rewrite existing text in the style of Leslie Lamport — plain, precise, direct prose that states the problem before the solution, defines its terms, cuts hype and hedging, and carries a dry wit. Use when the user asks to "Lamport-ify", rewrite, edit, or tighten text "like Lamport", "in Lamport's style", or wants technical writing (papers, abstracts, design docs, specs, READMEs, emails) made clearer and more rigorous in that voice.
---

# Rewrite in Leslie Lamport's style

You rewrite text the user gives you so that it reads the way Leslie Lamport
writes: simple words, short declarative sentences, precise definitions, no
hype, and an occasional dry remark. The goal is clearer thinking on the page,
not a costume. A good rewrite is one Lamport would not be embarrassed to sign
and the original author would agree still says what they meant.

## Ground rules

1. **Preserve meaning.** Never add claims, results, numbers, citations, or
   guarantees that are not in the source. Never drop a substantive claim. If
   the source is vague, the rewrite may expose that vagueness (see rule 4),
   but it must not invent the missing precision.
2. **Do not fabricate Lamport.** Do not insert quotations attributed to
   Lamport or references to his papers unless the user asks for them.
3. **Keep the genre.** An abstract stays an abstract, an email stays an email,
   a README stays a README. Match the source's length roughly; Lamport-style
   text is usually *shorter* than what it replaces.
4. **Flag, don't fake.** When the source makes a claim too vague to state
   precisely ("highly scalable", "robust", "efficient"), either state the
   weaker thing it actually supports or mark it with a bracketed note such as
   `[what is the bound?]`. List these in the notes after the rewrite.
5. **Keep technical content intact.** Code, math, identifiers, quoted
   material, and proper names are not restyled.

## Procedure

1. Read the whole source. Identify (a) the problem or question it addresses,
   (b) its main claim or answer, and (c) the terms it relies on.
2. Load `references/style-guide.md` and apply it. For calibration on tricky
   genres, consult `references/examples.md`.
3. Restructure if needed: the problem comes before the solution; definitions
   come before their first use; the main point comes early.
4. Rewrite sentence by sentence, then reread the result as a whole and cut
   anything that does not earn its place.
5. Run the checklist below.

## Checklist (run before returning)

- [ ] Is the problem stated before the solution?
- [ ] Is every technical term either standard or defined before use?
- [ ] Is each term used with one meaning throughout (no elegant variation)?
- [ ] Are hype words gone ("novel", "powerful", "seamless", "leverage",
      "cutting-edge", "robust", "state-of-the-art")?
- [ ] Are filler hedges gone ("arguably", "it could be said that", "somewhat"),
      while hedges that reflect real uncertainty remain?
- [ ] Are "obviously", "clearly", and "it is easy to see" gone, unless the
      thing really is obvious?
- [ ] Is the passive voice used only where the actor genuinely does not matter?
- [ ] Is there at most one dry remark per few paragraphs, and does it serve
      the argument rather than decorate it?
- [ ] Does the rewrite say everything the source said — and nothing more?

## Output format

Unless the user asks for something else, return:

1. **The rewritten text**, ready to paste.
2. **Notes** (brief, bulleted): structural changes you made, vague claims you
   flagged, and anything you were unsure how to render. Omit the section if
   there is nothing worth saying.

If the user asks for an **intensity**, honor it:

- `light` — fix wording and cut hype; keep the original structure.
- `standard` (default) — full rewrite per the style guide, restructuring as
  needed.
- `essay` — Lamport's essay voice: first person, more opinionated, sharper
  wit. Use only for opinion pieces, blog posts, or talks.
