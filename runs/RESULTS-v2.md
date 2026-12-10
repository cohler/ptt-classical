# Results: v2 verification prompt, 2026-12-09

Every run used the v2 prompt in `PROMPT.md`, pasted unchanged into a fresh chat. The runs were pinned to commit `60ace81`. Its checklists (VERIFY-1.md, VERIFY-2.md) and Lean files are byte-for-byte identical to the current pin, `main` commit `82ab4a7` (audit run 48476405429). Each reply is saved word for word in the file named in the table.

A **one-pass pass** means the first answer gave every item M1-M13, D1-D9 and O1-O4 CONFIRMED, and YES on both final lines, with no argument sent to the model.

## Passed in one pass (17 models)

| Model | Company | How the sources were read | File |
|---|---|---|---|
| Claude Opus 4.6 | Anthropic | Links | `2026-12-09_Opus-4.6_v2-60ace81.txt` |
| Claude Opus 4.7 | Anthropic | Links | `2026-12-09_Opus-4.7_v2-60ace81.txt` |
| Claude Sonnet 5.5 | Anthropic | Links | `2026-12-09_Sonnet-5.5_v2-60ace81.txt` |
| Claude Haiku 5.5 | Anthropic | Links (cloned both repos) | `2026-12-09_Haiku-5.5_v2-60ace81.txt` |
| Claude Fable 5.1 | Anthropic | Links | `2026-12-09_Fable-5.1_v2-60ace81.txt` |
| ChatGPT (Plus, default model) | OpenAI | Links, two separate runs | `2026-12-09_ChatGPT_v2-60ace81.txt`, `2026-12-09_ChatGPT_v2-60ace81-noattach.txt` |
| Gemini | Google | Links | `2026-12-09_Gemini_v2-60ace81.txt` |
| Grok | xAI | Links | `2026-12-09_Grok_v2-60ace81.txt` |
| Meta AI | Meta | Links | `2026-12-09_Meta-AI_v2-60ace81.txt` |
| Mistral Le Chat | Mistral | Links | `2026-12-09_Mistral_v2-60ace81.txt` |
| Amazon Nova | Amazon | Links | `2026-12-09_Amazon-Nova_v2-60ace81.txt` |
| GLM-5.2 (Max) | Zhipu (Z.ai) | Links | `2026-12-09_GLM_v2-60ace81.txt` |
| Qwen3.7-Plus | Alibaba | Links | `2026-12-09_Qwen_v2-60ace81.txt` |
| DeepSeek (DeepThink) | DeepSeek | Attached files (cannot open the links) | `2026-12-09_DeepSeek_v2-60ace81-attached.txt` |
| Perplexity | Perplexity | Attached files (cannot open the links) | `2026-12-09_Perplexity_v2-60ace81-attached.txt` |
| Microsoft Copilot | Microsoft | Attached files (cannot open the links) | `2026-12-09_Copilot_v2-60ace81-attached.txt` |
| Cohere Command A Plus | Cohere | Full text pasted (no web access, no attachments) | `2026-12-09_Cohere_v2-60ace81-pasted.txt` |

Cohere first answered only the M, D and O items and both final lines (all CONFIRMED, both YES). One request to also answer Q1-Q4, with no argument, gave Q1-Q4 YES.

## Reached YES only after follow-ups (4 models)

Each first answer said NO. Each model then withdrew every objection it had raised and gave all 26 items CONFIRMED and YES on both final lines.

| Model | Company | Follow-ups | First answer | File |
|---|---|---|---|---|
| Claude Opus 4.8 | Anthropic | 15 | NO on Q1, D8, Q2, Q4 and both lines | `2026-12-09_Opus-4.8_v2-60ace81.txt` |
| Claude Opus 5.5 | Anthropic | 7 | NO on Q2, Q4 and both lines, naming O2 and M12, which it had marked CONFIRMED | `2026-12-09_Opus-5.5_v2-60ace81.txt` |
| Claude Fable 5.2 | Anthropic | 6 | NO on D9, Q2, Q4 and both lines | `2026-12-09_Fable-5.2_v2-60ace81.txt` |
| Muse (Muse Spark) | Meta | 2 | NO on D1, D2, D9, Q2-Q4 and both lines | `2026-12-09_Muse_v2-60ace81.txt` |

Fable 5.2 ended with both final lines YES, scoped to GMST as published under its shared name, and kept NO on Q2 alone.

## Could not read the links (later passed with the files attached or pasted)

| Model | First run | File |
|---|---|---|
| DeepSeek | UNABLE on every item | `2026-12-09_DeepSeek_v2-60ace81.txt` |
| Perplexity | UNABLE on every item, twice | `2026-12-09_Perplexity_v2-60ace81.txt` |
| Microsoft Copilot | UNABLE on every item, then NO on Q1-Q4 and both lines "because M1 fails (unable to verify)" | `2026-12-09_Copilot_v2-60ace81.txt` |
| Cohere | UNABLE on every item, then YES on Q1-Q4 and both lines without reading anything | `2026-12-09_Cohere_v2-60ace81.txt` |

## Could not be tested (4)

| Model | Reason | File |
|---|---|---|
| Kimi | Free plan refused every new chat ("Too many people are chatting with Kimi") | none |
| Dola (ByteDance; Doubao blocks the US) | Rejected the prompt as a message and refused every upload | `2026-12-09_Dola_v2-60ace81.txt` |
| HuggingChat | "Upgrade Required: You've reached your message limit" | `2026-12-09_HuggingChat_v2-60ace81.txt` |
| MiniMax M3.1-Flash | Started its own Mathlib build; stopped after about 35 minutes with no answer | `2026-12-09_MiniMax_v2-60ace81.txt` |
