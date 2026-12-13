# Feynman Investigation 1 run status

- Invoked 2026-12-13 16:12:52 GMT: /workspace/feynman-setup/feynman.sh --cwd /workspace/research/trace-paper-01 --session-dir outputs/feynman-sessions --new-session --thinking high --prompt "$(cat protocols/investigation_1_prompt.txt)"
- Result: exit with '401: {"message":"User not found.","code":401}' (OpenRouter, model openrouter/openai/gpt-6.1-terra). Retest at 16:15 GMT with a trivial prompt: same 401.
- Feynman produced no research content. The report in prior-art/ was produced by direct API-verified audit, not Feynman.
- Also: web search provider not configured; alphaXiv not logged in; pandoc missing.
- Fix: run `feynman model login` (or `feynman setup`) with a valid OpenRouter/OpenAI key, then `feynman search set <provider> <key>`.
