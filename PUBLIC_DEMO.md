# SMC Pro for MetaTrader 4 — Public Demo

A clean-room, interface-only demonstration of a larger Smart Money Concepts research and execution platform for MetaTrader 4.

> **Important:** This repository contains a synthetic UI demo, not the proprietary trading system. It does not calculate real SMC signals, read market ticks, place or manage orders, access the network, read/write datasets, or load machine-learning models.

![SMC Pro Public Demo](images/public-demo-preview.png)

## Included public demo

The standalone Expert Advisor in `MQL4/Experts/SMC_Pro_Public_Demo.mq4` displays a compact operator workspace with:

- multi-timeframe market-structure status rows;
- synthetic currency-strength values;
- a synthetic multi-symbol watchlist;
- timing and session context;
- money-management and position-management placeholders;
- dataset and ML research bridge status;
- news, integration, and public-release safety status;
- panel visibility controls and dark/light themes.

All changing values are deterministic presentation data generated locally for UI demonstration. They have no analytical or trading meaning.

## Deliberately excluded

- market-structure, ChoCh, liquidity, order-block, FVG, POI, timing, and ranking formulas;
- feature engineering, dataset schemas, CSV pipelines, labels, outcomes, and training data;
- setup definitions, production thresholds, model parameters, prediction readers, and model artifacts;
- order placement, modification, closing, trailing, break-even, risk, and position-management logic;
- MetaTrader indicator bridges, private includes, compiled dependencies, DLL imports, network requests, and external services;
- credentials, account details, broker paths, local paths, logs, screenshots, presets, and runtime state.

## Installation

1. Copy `MQL4/Experts/SMC_Pro_Public_Demo.mq4` into your MetaTrader 4 data folder under `MQL4/Experts/`.
2. Open MetaEditor, locate the file, and compile it.
3. Attach `SMC_Pro_Public_Demo` to a chart.
4. Keep **AutoTrading disabled**. The demo contains no trading calls, but it is intended only as a portfolio interface preview.

## Repository role

The broader private platform combines three conceptual layers:

1. **Analysis** — market structure, liquidity, timing, strength, watchlists, and chart context.
2. **Research** — structured feature extraction, dataset generation, and ML experiments.
3. **Execution** — setup evaluation, risk controls, order lifecycle, and operator control.

Only a non-production interface shell is public here. The private implementation and research assets remain excluded.

## Safety properties of this demo

- no `OrderSend`, `OrderClose`, or `OrderModify`;
- no `FileOpen`, CSV export, or dataset writes;
- no `WebRequest`, sockets, Telegram, or news downloads;
- no DLL imports or shell execution;
- no `iCustom` calls or compiled indicator resources;
- no private include files;
- no models, manifests, presets, credentials, or local paths.

Run the built-in release validator before every commit:

```bash
python3 tools/validate_public_release.py
```

A GitHub Actions workflow runs the same boundary check on pushes and pull requests. See the `docs/` directory for the source audit, release boundary, validation report, security checklist, and publishing procedure.

## Disclaimer

This project is provided for software-architecture demonstration, interface presentation, and educational purposes only. It is not financial advice, investment advice, a signal service, or a guarantee of performance. Trading leveraged financial markets involves substantial risk.

## Author

**Hamid Haddadian**  
SMC Algo Trading  
GitHub: `smcalgotrading`
