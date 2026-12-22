# AI API pricing data

What AI models cost through their APIs, as data: list prices per million tokens for the models of Anthropic, OpenAI, Google, xAI, Mistral, Meta, DeepSeek, Perplexity and Azure OpenAI, with a dated log of every price change, launch and retirement since March 2026.

This is the data behind [compareai.today](https://compareai.today), a free price comparison run by [Digital Five](https://www.digitalfive.com). It is copied here once a day so you can pin a version, diff two dates or build on it without scraping the site.

## Files

| File | What it holds |
| --- | --- |
| [`data/pricing.json`](data/pricing.json) | Every model's current input and output price, tier, context window and notes. Also, for each provider, the pages its prices are read from and the day they were last read in full. |
| [`data/pricing.csv`](data/pricing.csv) | The same models, one row each. |
| [`data/price-changes.json`](data/price-changes.json) | Every logged price cut, price rise, launch, retirement, tier change and correction, each with its date. Newer entries carry the provider page they came from. |
| [`data/history/YYYY-MM.json`](data/history) | Every model's price in that month, one file a month. |
| [`data/check-log.json`](data/check-log.json) | Every run of the automated price check: when it ran, how far it read and what came of it. |

Prices are list prices in US dollars per million tokens, as each provider publishes them. What you pay can differ by region, usage tier or contract.

## How the data is made

An automated check compares each provider's pricing pages with its last copy of them every day, and reads every provider in full at least once a week. A second check works out every changed figure again before anything is published. The steps are set out in [how we check prices](https://compareai.today/methodology), and every run is in the [check log](https://compareai.today/check-log).

Most of that work is done by AI, working to written rules, and nobody reads every figure before it is published. So treat this as a carefully checked guide, not a quote. The mistakes we have made are listed under [corrections](https://compareai.today/corrections), and in `data/price-changes.json` as entries of type `correction`.

## How this repository is updated

A workflow here ([`.github/workflows/update.yml`](.github/workflows/update.yml)) runs once a day. It downloads the files above from compareai.today, checks each one, and commits them if anything changed. The commit history is therefore a dated record of the data: `git log -p data/pricing.csv` shows every change.

Nothing here is edited by hand. To report a wrong price, see [corrections](https://compareai.today/corrections#report).

## Using it

The data is free to reuse under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Please credit compareai.today with a link to <https://compareai.today>.

A raw file always has the same address, for example:

```
https://raw.githubusercontent.com/digitalfive-sites/ai-api-pricing-data/main/data/pricing.json
```

To cite one price, the site gives each logged change its own page with a line you can copy, such as [the Claude Opus 5.6 launch](https://compareai.today/price-changes/2026-12-21-claude-opus-5-6-launch).
