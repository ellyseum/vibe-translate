# vibe-translate

[![quality](https://github.com/ellyseum/vibe-translate/actions/workflows/quality.yml/badge.svg)](https://github.com/ellyseum/vibe-translate/actions/workflows/quality.yml) [![license](https://img.shields.io/github/license/ellyseum/vibe-translate)](LICENSE)

`trans` is a bash command-line translator that sends your text to the `claude` CLI with a target language, an optional vibe such as flirty or formal, and freeform style instructions, so the output reads like a person texting instead of a phrasebook. Arguments can come in any order.

## Examples

```bash
# Auto-detect: english → spanish, anything else → english
trans "hey what's up"
trans "hola que tal"

# Set a vibe
trans flirty "miss you lots"
trans formal "please review the attached"

# Target language
trans japanese "hey cutie"

# Extras — freeform instructions to the LLM
trans japanese "hey cutie" +romaji +no-kanji
trans korean "good morning" -- honorific polite

# Flags work too
trans -l french -e formal "where is the bathroom"
trans -m opus "this needs the big brain"

# Mix everything, any order
trans flirty japanese "hey cutie" +romaji
trans "miss you" spanish cute

# Pipes
echo "miss you lots" | trans flirty
cat message.txt | trans japanese +romaji
pbpaste | trans spanish

# Language pairs — translate between any two languages
trans spanish french "te extraño mucho"
trans -f spanish -l french "te extraño mucho"

# JSON mode — translate an entire translations file in one shot
cat en.json | trans --json japanese > ja.json
cat es.json | trans --json spanish french > fr.json
trans --json -f spanish -l french < es.json > fr.json
```

## Install

Requires [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (`claude` CLI).

```bash
git clone https://github.com/ellyseum/vibe-translate.git
cd vibe-translate
./install.sh
```

Or just copy the script:

```bash
curl -o ~/.local/bin/trans https://raw.githubusercontent.com/ellyseum/vibe-translate/main/trans
chmod +x ~/.local/bin/trans
```

## Usage

```
trans [language] [extras...] <text> [+extra...] [-- extras...]
```

**Args are position-independent.** It figures out what's what:
- One language name → target language
- Two language names → source and target (in order)
- Quoted multi-word string → text to translate
- Single word (not a language) → extra/style instruction
- `+word` → explicit extra
- Everything after `--` → extras
- Piped stdin → text to translate

### Flags

| Flag | Description |
|------|-------------|
| `-f, --from` | Source language (default: auto-detect) |
| `-l, --lang` | Target language |
| `-m, --model` | Claude model (`haiku`, `sonnet`, `opus`, default: `haiku`) |
| `-e, --extra` | Extra instruction (repeatable) |
| `--json` | Translate JSON values, preserve keys and structure |
| `-h, --help` | Show help |

### Supported languages

90+ languages. If Claude can translate it, `trans` recognizes it. Run `trans -h` to see the full list, or just try it — worst case it gets treated as text and you can use `-l` or `-f` to be explicit.

### Configuration

Set default languages via environment variables:

```bash
export TRANS_DEFAULT_LANG=french   # target language when none specified (default: spanish)
export TRANS_DEFAULT_FROM=spanish  # source language when none specified (default: auto-detect)
```

## How it works

It's a bash script. The arg parsing is deterministic — languages, extras, and text are classified by pattern matching. The actual translation is a single `claude -p` call with haiku. No translation API, no lookup tables, no dictionary files. Just a well-crafted prompt.

## License

[MIT](LICENSE)

---

By [ellyseum](https://github.com/ellyseum). This repository does not accept outside contributions; issues are welcome.
