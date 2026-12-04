# lamport-writing-style

A Claude skill that rewrites existing text in the style of Leslie Lamport.

Lamport writes plain, precise prose. He states the problem before the
solution, defines his terms, uses one word for one thing, distrusts
"obviously", and does not sell. When he is funny, it is dry and it makes a
point. This skill asks Claude to rewrite your text the same way, without
changing what it says.

The skill is about clearer writing, not imitation. It does not invent
Lamport quotations, and it will not invent precision your text lacks: when a
claim is too vague to state exactly ("highly scalable"), it flags it instead
of making something up.

## Layout

```
.claude-plugin/
  plugin.json          plugin manifest
  marketplace.json     lets this repo act as a one-plugin marketplace
skills/lamport-style/
  SKILL.md             entry point: rules, procedure, checklist, output format
  references/
    style-guide.md     the style, habit by habit
    examples.md        before/after rewrites across genres
install.sh             symlinks the skill into ~/.claude/skills
```

## Install

**As a personal skill (simplest).**

```sh
./install.sh          # symlink into ~/.claude/skills/lamport-style
./install.sh --copy   # or copy instead
```

**As a Claude Code plugin.** From Claude Code:

```
/plugin marketplace add spyrospav/lamport-writing-style-skill
/plugin install lamport-writing-style@lamport-writing-style
```

To install from a local clone, pass its path to `/plugin marketplace add`
instead.

**On claude.ai or the API.** Zip the `skills/lamport-style` directory and
upload it as a custom skill.

## Use

Ask for it in plain words:

- "Rewrite this abstract in Lamport's style: ..."
- "Lamport-ify this README section."
- "Light Lamport pass on this email — keep the structure."
- "Essay-mode Lamport rewrite of this blog post."

Intensities are `light` (wording only), `standard` (the default; restructures
as needed), and `essay` (first person, more opinionated). Claude returns the
rewritten text followed by brief notes on what it changed and what it flagged.

## License

MIT. See [LICENSE](LICENSE).
