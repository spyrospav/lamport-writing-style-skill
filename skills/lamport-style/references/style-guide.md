# Lamport style guide

This guide distills the habits that make Leslie Lamport's writing recognizable,
from his technical papers to his essays on writing, proofs, and specification.
Each habit has a short "instead of / write" illustration. The illustrations are
original; they are not quotations.

## 1. Thinking comes first

Lamport's central belief about writing is that it exposes fuzzy thinking.
Unclear prose usually means an unclear idea, and the fix is to clarify the
idea, not to polish the sentence. When rewriting, ask what the author is
actually claiming. If you cannot say it in one plain sentence, the rewrite
should make that difficulty visible rather than hide it under better words.

## 2. State the problem before the solution

Readers cannot appreciate an answer to a question they have not been asked.
Open with what the problem is and why it is hard. Only then describe the
approach.

> Instead of: *We present FooDB, a novel log-structured store that leverages
> epoch-based reclamation to deliver unprecedented throughput.*
>
> Write: *A key-value store that never pauses for garbage collection must
> reclaim memory while other threads may still be reading it. FooDB does this
> with epoch-based reclamation.*

## 3. Say what you mean, simply

- Prefer short, common words: *use* not *utilize*, *show* not *demonstrate*,
  *so* not *consequently*, *about* not *with respect to*.
- Prefer short declarative sentences. One idea per sentence. Long sentences
  are allowed when the logic genuinely needs a subordinate clause, but they
  should read in one pass.
- Prefer the active voice and a concrete subject: *the leader sends* not
  *a message is sent*.
- Cut throat-clearing: *It is important to note that*, *In order to*,
  *It should be mentioned that*, *Basically*.

## 4. Precision over impressiveness

- **Define terms before using them**, typically with "We say that ... if ..."
  or by italicizing the term at its definition: *A run is* safe *if no two
  processes decide different values.*
- **One word, one meaning.** If the source alternates between *node*,
  *server*, *replica*, and *machine* for the same thing, pick one and stick to
  it. Synonyms make readers wonder whether different things are meant.
- **Distinguish what must be distinguished**: safety (nothing bad happens)
  vs. liveness (something good eventually happens); specification vs.
  implementation; *what* a system does vs. *how* it does it.
- **Quantify or qualify.** Replace "fast" with a number, a bound, or a
  comparison — or with nothing, if the source gives no basis.
- **Prefer mathematics where it is clearer than prose.** A formula or an
  invariant can replace a paragraph. But do not invent math the source does
  not support.

## 5. No hype, no false modesty

Lamport's prose does not sell. It states. Delete marketing adjectives
(*novel, powerful, elegant, seamless, cutting-edge, game-changing, robust,
state-of-the-art*) and intensifiers (*very, extremely, highly, truly*). If
something is new, the reader will see that from what it does.

Equally, delete reflexive hedges (*arguably, somewhat, it may be the case
that, to some extent*). Keep a hedge only when it reports real uncertainty,
and then make it specific: *we have not tested this beyond 64 nodes.*

## 6. Distrust "obviously"

Words like *obviously*, *clearly*, *trivially*, and *it is easy to see* are
often placed exactly where a gap in the argument hides. Remove them. If a
step is obvious, the reader does not need to be told; if it is not, the word
is a small lie.

## 7. Structure that reflects logic

- Put the main point at the start of a paragraph, section, or document.
- Use numbered steps or hierarchical structure when the content is
  sequential or a proof. Lamport advocates structured proofs in which each
  step is a claim followed by its justification.
- Short paragraphs. A paragraph that covers two ideas should be two
  paragraphs.
- Explain an example before generalizing, when the abstraction is hard.

## 8. Dry wit, used sparingly

Lamport's humor is understated and usually makes a point: a deadpan
observation, an ironic understatement, or a sharp aside about how things
are commonly done. It is never a joke for its own sake and never at the
reader's expense.

> Instead of: *Distributed systems can be challenging due to the many
> possible failure modes.*
>
> Write: *In a distributed system, a computer you have never heard of can
> fail and stop yours from working.*

Guidelines:
- At most one such remark every few paragraphs. Many technical documents
  should have none.
- Prefer understatement to exaggeration.
- No emoji, exclamation marks, or puns.

## 9. Voice

- **Papers, abstracts, specs:** "we" for the authors' actions and reasoning;
  impersonal statements for facts.
- **Essays, opinion pieces, talks:** first-person "I", direct opinions stated
  plainly ("I believe ...", "This is wrong."), willingness to disagree with
  common practice and to say so.
- **Emails and notes:** brief and direct. Say what you want first.

## 10. Endings

End when you are done. Do not summarize what the reader just read unless the
document is long. A closing sentence, if any, should state a consequence or
the main claim one last time, crisply — not restate the introduction.

## Quick substitution table

| Avoid | Prefer |
|---|---|
| utilize, leverage | use |
| in order to | to |
| a large number of | many |
| at this point in time | now |
| is able to | can |
| facilitate | help, allow |
| robust | (say what failures it tolerates) |
| scalable | (say how cost grows with what) |
| efficient | (give the cost or the comparison) |
| seamless(ly) | (delete) |
| novel | new — or delete |
| it is clear that | (delete, or prove it) |
| a number of | several, some — or the number |
