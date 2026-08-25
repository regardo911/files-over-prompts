<!-- Chapter 4, Mechanism B. A reference card, not a runnable thing. Nothing in this repo calls either API and neither key is ever read from an environment here. -->

# Mechanism B request card

The phone-first path. Notion holds the memory pack, an iOS Shortcut reads it and posts
it to Anthropic as the system prompt. Two API keys, both yours, both placeholders on
this page.

The Reddit post this pattern comes from is eight lines long and does not publish a
Notion schema, Shortcut code or prompt body. Everything below is the book's worked
example of the architecture that post describes. It is not that person's
configuration, and three YouTube videos that claim otherwise invented their specifics.

## Notion database

One database called `Memory Pack`. Five rows, one `Content` rich-text property each:

```
Identity | Active Projects | Active Accounts | Constraints | How To Talk To Me
```

Same content you put in `memory-pack.md`. Once this exists, Notion is canonical and
the local file is the backup.

## Shortcut action 1: read the memory pack

```
POST https://api.notion.com/v1/databases/<your-db-id>/query

Authorization: Bearer <NOTION_API_KEY>
Notion-Version: 2022-06-28
Content-Type: application/json

{}
```

## Shortcut action 2: concatenate

Extract the rich-text content of the five rows. Concatenate into one string. That
string becomes the system prompt.

## Shortcut action 3: ask Claude

```
POST https://api.anthropic.com/v1/messages

x-api-key: <ANTHROPIC_API_KEY>
anthropic-version: 2023-06-01
content-type: application/json

{
  "model": "claude-opus-4-7",
  "max_tokens": 4096,
  "system": "<the concatenated memory pack from action 2>",
  "messages": [{"role": "user", "content": "<the Shortcut input>"}]
}
```

Two shapes worth getting right. `system` is top-level, not a role inside `messages`.
The `messages` array accepts only `user` and `assistant`.

The model ID above is the one the book printed. The API accepts any valid ID and the
newest Opus changes, so check Anthropic's current model list before you wire the
Shortcut rather than trusting a string in a book or in this file.

Canonical docs: `platform.claude.com/docs/en/api/messages`.

## When it fails

`401` means the API key is wrong.

`400` means the body JSON is malformed. The usual cause is forgetting to escape the
memory pack content as a JSON string, which bites the moment somebody's project name
has a quote in it.

## Invocation

Home screen icon, share sheet, or a voice trigger. Any of the three. The point is that
the phone and the laptop read the same memory pack, because Notion is the one copy.
