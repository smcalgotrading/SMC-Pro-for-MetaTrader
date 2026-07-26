# Public Release Boundary

## Release model

This package is a **clean-room public interface shell**. The public EA was written independently as a small chart-object UI and does not contain reduced, renamed, obfuscated, or selectively copied sections of the private strategy implementation.

## Publicly included

- one standalone MQL4 Expert Advisor;
- synthetic dashboard values;
- panel show/hide controls;
- dark and light presentation themes;
- documentation and a static preview;
- no external runtime dependencies.

## Private and excluded

The following categories must remain outside this repository and its Git history:

- all original `.mq4`, `.mqh`, `.ex4`, and resource files from the production project;
- structure, liquidity, order-block, FVG, POI, signal, scoring, and setup logic;
- dataset generation and feature-writing functions;
- CSV schemas and real sample datasets;
- model readers, model files, manifests, thresholds, and prediction outputs;
- money-management, trade-management, and execution functions;
- news download logic, network integrations, DLL calls, and shell execution;
- license/security implementation, passwords, tokens, account identifiers, and machine-bound data;
- broker, terminal, Windows, or user-specific paths;
- `.set` presets, logs, backtests, screenshots containing private settings, and runtime artifacts.

## Non-equivalence statement

The public demo must not be described as a lite trading version, signal generator, backtestable strategy, dataset generator, or executable subset of the production system. It is an interface and architecture demonstration only.
