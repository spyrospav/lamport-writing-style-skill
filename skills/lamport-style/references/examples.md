# Worked examples

All examples are original. They illustrate the transformations; they are not
quotations from Lamport.

---

## 1. Paper abstract (standard)

**Before**

> In today's rapidly evolving cloud landscape, ensuring data consistency
> across geographically distributed replicas has become an increasingly
> critical challenge. In this paper, we propose Meridian, a novel and highly
> scalable consensus protocol that leverages hybrid logical clocks to
> seamlessly deliver strong consistency with significantly reduced latency.
> Extensive experiments demonstrate that Meridian substantially outperforms
> state-of-the-art approaches.

**After**

> Replicas in different data centers must agree on the order of updates.
> Doing this with a consensus protocol usually costs at least one wide-area
> round trip per update. Meridian is a consensus protocol that uses hybrid
> logical clocks to avoid that round trip when updates do not conflict. In
> our experiments, it had lower latency than [which protocols? by how much?].

**Notes**
- Moved the problem to the front and dropped the scene-setting first sentence.
- Removed *novel, highly scalable, seamlessly, significantly, substantially,
  state-of-the-art*.
- "Strong consistency with reduced latency" was replaced with the mechanism
  the source implies; please confirm the "when updates do not conflict"
  condition is correct.
- Flagged the unspecified comparison.

---

## 2. Design doc paragraph (standard)

**Before**

> The service should be robust to failures. Nodes communicate via heartbeats,
> and if a server stops responding, the replica will be considered dead and a
> new machine will be spun up to take its place, which obviously guarantees
> high availability.

**After**

> We say a node has *failed* if it has not sent a heartbeat for T seconds.
> When a node fails, the service starts a replacement. This keeps the service
> available as long as [how many?] nodes are running. It does not handle a
> node that is slow but still sending heartbeats.

**Notes**
- *Nodes, server, replica, machine* referred to the same thing; unified as
  *node*.
- Defined *failed* before using it. T is a placeholder; the source gave no
  timeout.
- Removed "obviously"; the availability claim needed a condition, which I
  flagged.
- Added the slow-node limitation because it follows directly from the
  stated mechanism. Delete it if you prefer not to mention it.

---

## 3. README intro (light)

**Before**

> 🚀 Blazingly fast, super lightweight config parser for Rust! Easily load
> your configs with zero hassle!!

**After**

> A configuration-file parser for Rust. [What makes it fast or light? For
> example: number of dependencies, binary size, or a benchmark.]

**Notes**
- "Blazingly fast" and "super lightweight" are claims without content. I
  removed them and left a placeholder; replace it with whatever is true, or
  delete it.
- "Easily load your configs with zero hassle" says nothing a README reader
  would not assume; deleted.

---

## 4. Email (standard)

**Before**

> Hi all, I just wanted to reach out and touch base regarding the upcoming
> release. I think it might potentially be a good idea for us to perhaps
> consider delaying it by a week or so, since there are a number of open
> issues that could possibly affect stability.

**After**

> Hi all,
>
> I propose we delay the release by one week. There are [N] open issues
> that could affect stability.

**Notes**
- Put the request first and removed five layers of hedging ("just wanted
  to", "I think", "might potentially", "perhaps consider", "or so").
- "A number of" should be the actual number.

---

## 5. Opinion piece (essay)

**Before**

> Many engineers feel that writing specifications before coding can slow
> teams down. While this concern is understandable, it may be worth
> considering that specifications can sometimes help catch certain design
> issues earlier in the process.

**After**

> Many engineers believe that writing a specification before coding slows
> them down. I think they have it backwards. Coding without a specification
> is fast in the way that driving without a map is fast: you make excellent
> time until you discover where you are. A specification finds design errors
> while they are still cheap to fix.

**Notes**
- Essay intensity: switched to first person and stated the opinion plainly.
- Added one analogy as the single dry remark. The source's claim ("helps
  catch design issues earlier") is preserved, without its hedges.
