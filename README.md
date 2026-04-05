# Oracle Park Statcast Heatmap

A Ruby on Rails app that maps real MLB Statcast batted ball data onto an interactive Oracle Park seating chart, then uses the Claude API to generate plain-English fan insights for each section.

Built as a portfolio project demonstrating data pipeline design, third-party API integration, and AI feature development — the core intersection of Underdog Sports' engineering work.

---

## What it does

Pulls 2024 Statcast batted ball data from Baseball Savant, maps each hit's spray coordinates to an Oracle Park seating section, and renders a color-coded heatmap in the browser. Clicking any section triggers an AJAX call that aggregates the section's stats and sends them to Claude, which returns a 2–3 sentence fan-facing insight explaining what the data means in practical terms — how often balls reach that zone, what types land there, and any handedness patterns worth knowing.

Includes a McCovey Cove splash hit tracker as a Giants-specific bonus feature.

---

## Features

- **Interactive SVG heatmap** — sections colored green to red by ball frequency, with section number and count labels
- **Handedness filter** — toggle between all batters, left-handed only, or right-handed only; heatmap re-renders instantly
- **Claude-powered insights** — click any section to see aggregated Statcast stats and an AI-generated fan insight
- **Response caching** — Claude is called once per section per filter combination; results cached for 24 hours
- **Splash hit tracker** — dedicated view listing notable McCovey Cove splash hits with batter, date, pitcher, and distance
- **Graceful error handling** — fallback message if Claude API is unavailable; invalid CSV rows skipped silently

---

## Architecture

```
app/
├── controllers/
│   ├── heatmap_controller.rb       # aggregates section stats, serves AJAX JSON
│   └── splash_hits_controller.rb   # splash hit index view
├── models/
│   ├── batted_ball.rb              # scopes: left_handed, right_handed, home_runs, fouls
│   └── splash_hit.rb              # scopes: by_season, chronological
├── services/
│   ├── statcast_service.rb         # reads CSV, maps coordinates, batch inserts
│   ├── section_mapper.rb           # maps hc_x / hc_y to Oracle Park section numbers
│   └── claude_insight_service.rb   # calls Anthropic API, caches responses
└── views/
    ├── heatmap/index.html.erb      # SVG heatmap + insight panel + filter UI
    └── splash_hits/index.html.erb  # splash hit tracker table
```

### Data flow

```
Baseball Savant CSV → StatcastService → SectionMapper → PostgreSQL
                                                              ↓
Browser click → HeatmapController → ClaudeInsightService → JSON response
                                                              ↓
                                                    Insight panel (AJAX)
```

---

## Key concepts demonstrated

- **Data pipeline design** — background import task, coordinate mapping, batch inserts with `insert_all`
- **Service object pattern** — three single-responsibility services, each independently testable
- **AI as a product feature** — Claude integrated meaningfully as a fan-facing insight layer, not a chatbot
- **Caching strategy** — Rails memory cache prevents redundant Claude API calls per section/filter combo
- **Dependency inversion** — controller depends on service interfaces, not implementations
- **AJAX-driven UI** — section detail fetched asynchronously without page reload
- **RSpec test suite** — unit tests for all three service objects with mocked external dependencies

---

## Data sources

- `baseballsavant.mlb.com/statcast_search/csv` — free Statcast export, no auth required (filter venue_id=2395 for Oracle Park)
- `statsapi.mlb.com` — MLB's official stats API, free, no auth required
- Section coordinate geometry based on IdealSeat's Oracle Park mapping (2012–2014; geometry unchanged)

---

## Running locally

**Prerequisites:** Ruby 3.3.6, Rails 8, PostgreSQL

```bash
git clone https://github.com/your-username/oracle_park_heatmap.git
cd oracle_park_heatmap
bundle install
rails db:create db:migrate
```

**Add your Claude API key:**
```bash
EDITOR="code --wait" rails credentials:edit
```
Add:
```yaml
anthropic:
  api_key: your_key_here
```

**Seed the database:**

Download the Statcast CSV from Baseball Savant and place it at `db/data/statcast_2024.csv`, then:
```bash
rails statcast:import
```

**Enable caching and start the server:**
```bash
rails dev:cache
rails server
```

Visit `http://localhost:3000`

---

## Running tests

```bash
bundle exec rspec
```

The test suite covers:

- `SectionMapper` — coordinate-to-section mapping, boundary cases, nil handling
- `StatcastService` — CSV parsing, valid row import, invalid row skipping
- `ClaudeInsightService` — API response handling, response caching, error fallback
- Request specs for all routes

---

## Tech stack

- Ruby 3.3.6 / Rails 8
- PostgreSQL
- Anthropic Ruby SDK (`anthropic` gem v1.28.0)
- Faraday (HTTP client)
- RSpec + Webmock (testing)
- SVG + vanilla JS (heatmap UI, no frontend framework)
- Baseball Savant Statcast API
