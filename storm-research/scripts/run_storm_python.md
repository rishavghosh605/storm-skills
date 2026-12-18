# Optional: run the original Python STORM engine

Use only if the user has LLM + search API keys and wants the upstream implementation.

```bash
pip install knowledge-storm
git clone https://github.com/stanford-oval/storm.git   # for examples/
python storm/examples/storm_examples/run_storm_wiki_gpt.py \
  --output-dir ./storm-runs/<slug> --retriever bing \
  --do-research --do-generate-outline --do-generate-article --do-polish-article
```
Needs `secrets.toml` (OPENAI_API_KEY, BING_SEARCH_API_KEY or another retriever). Supported retrievers: YouRM, Bing, VectorRM (own docs), Serper, Brave, SearXNG, DuckDuckGo, Tavily, Google, Azure AI Search.

To inject roles from `storm-roles`: pass them as the persona list by subclassing `StormPersonaGenerator` / `CreateWriterWithPersona` in `knowledge_storm/storm_wiki/modules/persona_generator.py` and returning your roster instead of generated personas. Output (`storm_gen_article_polished.txt`, `url_to_info.json`) can be fed into Stage 3 (audit) of this skill.
