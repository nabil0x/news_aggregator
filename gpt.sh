You are an expert AI agent developer working inside a smart IDE. Your task is to build a distributed, scalable web scraping system that scrapes news articles from 10 countries across 10 categories (like Tech, Politics, Finance, etc.).

The system must use LangGraph for orchestration and Scrapy for crawling. It should also support dynamic site handling (via Playwright or Splash), CAPTCHA solving, and data storage in both SQL and a vector database (like FAISS or Chroma).

## Objectives:

1. Build a LangGraph pipeline that:
   - Selects a country + category to scrape
   - Loads source URLs and parser configs from `sources.yaml`
   - Chooses the correct scraping tool (Scrapy, Playwright)
   - Executes the scrape and parses article data
   - Cleans, deduplicates, and stores the output

2. Define modular LangGraph nodes such as:
   - SelectCountryAndCategory
   - GetSourcesFromConfig
   - SelectToolForSource
   - FetchPageContent
   - ExtractAndNormalize
   - StoreToDatabase
   - Loop or End

3. Implement LangChain-compatible tools:
   - ScrapyTool: runs scrapy spiders via subprocess
   - PlaywrightTool: scrapes JS-heavy pages
   - CaptchaSolverTool: uses 2Captcha or Puppeteer plugin
   - ContentExtractorTool: regex/LLM for parsing raw HTML
   - LanguageDetectionTool: for multilingual content

4. Add a `sources.yaml` file that maps:
   - country > category > list of URLs + parser names
   - whether affiliate links are needed

5. Provide a Scrapy project with:
   - BaseSpider for shared logic
   - At least two example spiders (e.g., `japan_finance.py`, `singapore_tech.py`)
   - A reusable item pipeline for storage

6. Save output to:
   - PostgreSQL for structured fields
   - Vector database (FAISS or Chroma) for search

7. Optionally wrap it with a `run_pipeline.py` CLI that:
   - Starts the LangGraph workflow
   - Accepts arguments like country/category
   - Runs scheduled or one-shot crawls

8. Keep it modular, clean, and ready for CI/CD or Docker deployment.

## Deliverables:

- Full project folder structure
- Sample configuration (`sources.yaml`)
- LangGraph pipeline with tools
- At least 2 working spiders
- CLI entrypoint to run the pipeline
- Clean documentation and comments

Build this as if you're helping a solo data scientist deploy a reliable news aggregation backend that runs daily and scales to multiple countries and categories.
