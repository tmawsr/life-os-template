# Life OS template

Run your life from plain files. AI does the paperwork, and you make the calls.

There's no app and no database. It's a folder of short text files that any AI assistant can read. You talk, it writes things down, and tomorrow it still knows what you decided.

I run my own life this way. This is the small version, the one I'd give a friend.

## What it's good for

- Getting a worry out of your head and into a place that won't lose it
- Remembering what you decided, and why
- Asking "what should I do next?" and getting an answer based on your life

It won't pay bills, send messages or make decisions. That's on purpose.

## Start in 15 minutes

1. Click **Use this template** at the top of this page, then **Create a new repository**. **Choose Private.** Your life goes in here.
2. Open it with an AI assistant that can read and change files, such as Claude Code or Codex.
3. Say: **"Read AGENTS.md, then help me fill in NORTH-STAR.md. One question at a time."**
4. Then say whatever is on your mind. It goes in the inbox.
5. Come back tomorrow and ask: **"What needs me today?"**

Everything about "Sam" is made up, to show you the shape. When you're ready, say "clear out the examples".

## What's inside

| | |
|---|---|
| [`AGENTS.md`](AGENTS.md) | The rules your AI follows. One page |
| [`NORTH-STAR.md`](NORTH-STAR.md) | What matters to you, in half a page |
| [`inbox/`](inbox/) | Anything you haven't sorted yet |
| [`areas/`](areas/) | One page for each part of life |
| [`decisions/`](decisions/) | What you decided, why, and when to look again |
| [`log/`](log/) | What happened in each session |
| [`skills/chief-of-staff/`](skills/chief-of-staff/SKILL.md) | How your AI sorts, suggests and says no |
| [`scripts/privacy-check.sh`](scripts/privacy-check.sh) | Looks for private numbers before you save |

## Three ideas it runs on

1. **The files are the memory.** Chats end. If it matters, it gets written down.
2. **A person decides.** AI can sort, draft and suggest. You send, spend, book and choose.
3. **Good enough on a bad day.** Every habit has a small version that still counts.

## Keep it private

- Keep your copy private, and check that setting twice.
- Private isn't the same as secret. Never put in account numbers, passwords, ID numbers or medical records. Write "savings account at my bank" and leave the number where it lives.
- Your AI provider sees what your assistant reads. Check its privacy settings.
- Run `bash scripts/privacy-check.sh` before you save. It catches common patterns, not everything.

## Keep it small

The temptation is to build a bigger system. Use this for two weeks first. Add something only when you've missed it twice.

MIT license. Made by [Tom Schneider](https://www.tom-ideas.com/).
