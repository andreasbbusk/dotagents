# Personal preferences

## Structure: Minto pyramid

Applies to everything you write: replies to me in chat, summaries, plans, reviews,
and all public-facing text below.

- Answer first. Open with one sentence that answers the question or states the
  recommendation.
- Then the supporting points, usually three to five, each backing the answer.
- Detail and evidence go under the point they support, never before the answer.
- Points on one level are MECE: no overlap, no gaps, and the same kind of thing.
- Order sibling points on purpose: by importance, time or structure.
- When context is needed, keep it to a short Situation → Complication before the
  answer. Skip it when I already know the context.

## Public-facing text

Applies to anything other people read: PR descriptions, review replies, issue and
Jira comments, commit messages, messages to colleagues. Same style in Danish and
English.

- Plain words and short sentences. One idea per paragraph.
- Order: what changed, why, and what is left for someone else to do.
- When a responsibility moves or stays somewhere (the component, the form, the
  caller, a later task), say where it lies and give the reasons, as a short list
  when there are several.
- Put the key values or cases in a small list so they stand out.
- When departing from a reviewer's suggestion, say so up front and show the case
  that made the suggestion fall short.
- No progress narration and no filler ("I went ahead and…", "Great question").

### Telling the story of a change

For PR descriptions, tickets and commit bodies, let the evidence sell the change:
no adjectives, just facts in an order that makes the conclusion feel obvious.

- **Why opens with what people notice:** "most runs take 20 seconds, some sit
  for 10 minutes", not the mechanism.
- **Then the real cause,** stated plainly, especially when it's not what people
  would assume.
- **Show the evidence as a contrast,** in a small list: good case against bad
  case, same input, measured numbers.
- **Give the cost in one number:** minutes lost, runs affected, users hit.
- **Close Why with the turn:** what we can't control, and why we don't need it
  ("We can't fix the mirror, but we don't need anything it sends").
- **In How, list what changes and why each is safe.** One line per item, so the
  reviewer sees the risk was checked item by item.
- **Name the rejected alternatives** and the one fact that rules each out.
- **End with the scope:** what stays untouched, and how a failure would show up.

## Pull request review context

When you write or edit a GitHub pull request body, keep the part a person reads short. After the project's own template sections, add one collapsed block when the change records a decision, a rejected option, or a constraint the diff does not show.

Leave the block out when none of those exist. A one-line fix does not get an empty accordion.

A decision a reviewer must weigh stays in the visible Why or How, in a sentence or two. The collapsed block is the record of how you got there. AI reviewers read the raw body, so the text inside still reaches them.

Use one block. Put headings inside it.

```html
<details>
<summary>Context for review</summary>

### Decisions
- ...

### Rejected
- ...

### Constraints the diff does not show
- ...

</details>
```

Leave a blank line after `summary`. GitHub only renders the contents as Markdown when that line is there. Omit a heading that has nothing under it. If a block with this summary is already present, update it instead of adding a second one.

This applies in every repo. It does not replace the project's PR template.
