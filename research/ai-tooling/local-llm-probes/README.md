# Local LLM probes

Fixed prompts for comparing local models with `scripts/llm-bench.py --probes`. Each file holds the prompt after `<!-- prompt -->` and the grading key after `<!-- expected -->`; the harness sends only the prompt. Don't edit a probe once results exist for it — add a new one instead, so runs stay comparable.

Results and grades: `research/ai-tooling/local-llm-runs/`. Journal: [`local-llm-experiment-journal.md`](../local-llm-experiment-journal.md).
