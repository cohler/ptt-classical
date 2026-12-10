# Running the verification without links

Some AI tools cannot open the links in `PROMPT.md`. This folder holds the same sources as files, pinned to the same commits as `PROMPT.md` (ptt-classical `main` commit `82ab4a7`, audit run 48476405429).

| File | What it is |
|---|---|
| `prompt.txt` | The prompt block from `PROMPT.md`, unchanged |
| `physical-tether-theorem.pdf` | The paper |
| `bundle.txt` | The ten other linked files (both checklists, the audit, all seven Lean files), each starting with a line giving its URL |
| `fulltext.txt` | One file holding everything: a preamble, the prompt, the paper's text extracted from the PDF, and the bundle |
| `build.sh` | Rebuilds `prompt.txt`, `bundle.txt` and `fulltext.txt` from the pinned commits |

## Three ways to run it

**1. Links (default).** Paste the prompt from `PROMPT.md` into a fresh chat. Use this whenever the tool can open web links.

**2. Attach two files.** For tools that cannot open the links but accept attachments (DeepSeek, Perplexity, Microsoft Copilot). Start a fresh chat, attach `physical-tether-theorem.pdf` and `bundle.txt`, then paste this line followed by the prompt:

```
The two attached files are exact copies of every linked source: the paper PDF, and a bundle containing all ten other linked files, each marked with its URL. Read them in place of the links.
```

If the tool will not accept a message that long, also attach `prompt.txt` and send only:

```
Follow the instructions in prompt.txt exactly. The other two attached files are exact copies of every source it links: the paper PDF, and a bundle of the ten other linked files, each marked with its URL. Read them in place of the links.
```

**3. Paste one file.** For tools with no web access and no attachments (the Cohere playground). Open `fulltext.txt`, select all, copy, and paste it as the message.

## Rebuilding after a repin

When `PROMPT.md` is repinned, run `./build.sh` from the repository root. It reads the commit and audit hashes from `PROMPT.md`, so these files always match it. It needs `git`, `curl` and `pdftotext` (from poppler: `brew install poppler`).
