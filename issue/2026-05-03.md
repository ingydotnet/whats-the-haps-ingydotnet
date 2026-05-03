# The Ingy Daily

> What's the haps?

**Week of April 27 -- May 3, 2026** | Issue #1

---

## Front Page

### Makes Gets a Spring Cleaning

It was a quiet week across Ingy's repo empire, but the
[Makes](https://github.com/makeplus/makes) build system saw a nice burst of
maintenance activity on April 30th.

The big move was a **bulk version update** across 18 tool definitions --
everything from `asdf` and `babashka` to `rust`, `uv`, and `wasmtime` got
bumped to their latest releases.
That's the kind of unglamorous work that keeps downstream projects from
drifting into "works on my machine" territory.
If you depend on Makes to bootstrap your dev environment (and you do), this
is the commit that matters.

A separate fix landed for `yq.mk`, correcting a version string issue.
Small but important -- a broken `yq` version would silently give you the
wrong binary, which is exactly the kind of bug that eats an afternoon.

Over in the **YAMLScript** world
([yaml/yamlscript](https://github.com/yaml/yamlscript)), things were
quieter on the commit front, but issue
[#264](https://github.com/yaml/yamlscript/issues/264) ("Building
documentation") got some attention.
A user wants to generate PDFs from the YAMLScript docs for offline
reference -- a nice signal that people are actually reading the docs and
wanting more from them.

The `ingydotnet/yamlscript` and `ingydotnet/git-hub` repos were dormant
this week.
Sometimes no news is good news -- the last YAMLScript activity on the
`yaml` org was the AI skill education work from mid-April, and `git-hub`
has been stable since its 2022 maintenance cycle.

**Bottom line:** Makes is the workhorse that got attention this week, and
it deserved it.

---

## The Funnies

### xkcd #3240: "Bottle"

**[Bottle](https://xkcd.com/3240/)**
#3240 | 2025-05-01

![Bottle](https://imgs.xkcd.com/comics/bottle.png)

> *"I know it seems impossible, but the trick is that I sailed in here
> when I was very young."*

Classic Munroe -- taking the old "ship in a bottle" puzzle and flipping it
on its head.
Instead of asking how the ship got into the bottle, the punchline is that
the *sailor* grew up inside one.
It's the kind of deadpan absurdity that makes you snort coffee out your
nose if you're not careful.

There's something oddly relatable here for anyone who's been deep inside a
codebase so long they can't remember how they got in.
You didn't build the bottle around yourself -- you just... sailed in when
you were young and never left.

---

## Steely Dan Corner

### Track of the Week: "Deacon Blues"

*From the album Aja (1977)*

If there's a Steely Dan song that captures the feeling of a quiet week in
open source, it might be "Deacon Blues."
The narrator dreams of being a saxophonist -- not the best, not the
flashiest, just someone who gets to play.

> *"I'll learn to work the saxophone / I'll play just what I feel"*

There's something in that sentiment for any maintainer pushing version
bumps on a Wednesday afternoon.
You're not shipping a moonshot.
You're not rewriting the architecture.
You're just keeping the machine running, and there's a quiet dignity in
that.

"Deacon Blues" is also peak Fagen-Becker studio craft -- the horn
arrangements are immaculate, the rhythm section is liquid, and the whole
thing somehow manages to sound both melancholy and triumphant.
Seven minutes of pure sophistication that rewards every re-listen.

If you haven't revisited *Aja* in a while, this is your sign.

---

*That's a wrap for Issue #1.
See you next week -- same haps, same channel.*
