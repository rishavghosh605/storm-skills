# storm-research config (edit freely; user overrides in the request win)

depth: standard            # quick | standard | deep  (sets defaults below)

# depth presets            quick  standard  deep
max_perspectives: 4        # 3      4-5       6-8
max_turns: 4               # 2      4         6
max_queries_per_turn: 3    # 2      3         4
top_k: 3                   # 2      3         5
stop_after_stale: 2        # adaptive stop: end a conversation after N turns with no new claims
max_total_searches: 80     # hard budget across the run

always_include_perspectives: [generalist, skeptic]   # original STORM does not guarantee these

models:                    # cheap for chatter, strong for writing (STORM's own recommendation)
  conversation: haiku
  audit: sonnet
  outline: sonnet
  writing: sonnet
  review: sonnet

source_rules:
  tiers: [primary, reputable-secondary, blog-forum, unknown]
  min_tier_for_key_claims: reputable-secondary
  exclude_domains: []      # e.g. content farms; add per project
  prefer_domains: []

report:
  format: wiki             # wiki | brief | decision-memo | comparison | action-brief | learning-guide (set by storm-learn; layout in storm-learn/templates/learning-guide.md)
  length: medium           # short | medium | long
  citation_style: "[S#]"
  neutral_tone: true
  include_disagreements: true
  include_confidence: true

workdir: ./storm-runs/<slug>/
