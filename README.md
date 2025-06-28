langgraph-news-scraper/
├── agents/
│   ├── country_agent.py                # LangGraph graph logic per country
│   └── tools.py                        # LangGraph tool definitions (Scrapy, Playwright, etc.)
│
├── scrapy_spiders/
│   ├── scrapy_spiders/
│   │   ├── __init__.py
│   │   ├── items.py                    # Scrapy item definitions
│   │   ├── middlewares.py             # Optional: proxy/user-agent
│   │   ├── pipelines.py               # Save to DB
│   │   ├── settings.py                # Scrapy settings
│   │   ├── base_spider.py             # Base spider class with shared parsing logic
│   │   ├── japan_finance.py           # Example spider for Japan Finance
│   │   └── singapore_tech.py          # Another example
│   └── scrapy.cfg                     # Entry point for scrapy
│
├── config/
│   └── sources.yaml                   # Country/category/URL/parser map
│
├── data/
│   ├── logs/                          # Scrapy logs
│   └── outputs/                       # Scraped JSON/CSV
│
├── langgraph_pipeline/
│   ├── graph_builder.py              # LangGraph StateGraph construction
│   ├── nodes/
│   │   ├── select_country.py
│   │   ├── fetch_sources.py
│   │   ├── choose_tool.py
│   │   ├── run_scraper.py
│   │   ├── extract_and_clean.py
│   │   └── store_article.py
│   └── memory/
│       ├── vectordb.py               # FAISS/Chroma DB config
│       └── postgres.py               # Structured DB connection
│
├── scripts/
│   ├── run_pipeline.py               # Run LangGraph pipeline
│   └── launch_docker_scrapy.sh      # Launch spider containers with Docker
│
├── requirements.txt
├── docker-compose.yml               # Optional: For Redis, proxies, PostgreSQL
├── .env                             # Secrets & API keys
└── README.md
