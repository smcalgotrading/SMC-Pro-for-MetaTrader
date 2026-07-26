# GitHub Integration Procedure

This package is prepared for the existing repository:

`smcalgotrading/SMC-Pro-for-MetaTrader`

## Recommended safe workflow

Use a fresh clone or a newly downloaded copy of the public repository. Do not work inside the private project directory.

```bash
git clone https://github.com/smcalgotrading/SMC-Pro-for-MetaTrader.git
cd SMC-Pro-for-MetaTrader
```

Copy the contents of this package into the repository root. Preserve any public screenshots you still want to keep. The package includes an MIT license for the independently written demo; compare it with the repository's current `LICENSE` and replace that file only as a deliberate licensing decision. Then inspect the result:

```bash
git status --short
git diff -- README.md .gitignore LICENSE
git diff -- MQL4/Experts/SMC_Pro_Public_Demo.mq4
git diff -- docs/
```

Run release-boundary searches:

```bash
grep -RInE 'OrderSend|OrderClose|OrderModify|FileOpen|FileWrite|FileRead|WebRequest|#import|ShellExecute|iCustom' . 
grep -RInE 'password|token|secret|account|AppData|MetaQuotes|Terminal' .
find . -type f \( -name '*.ex4' -o -name '*.set' -o -name '*.csv' -o -name '*.pkl' -o -name '*.joblib' -o -name '*.zip' \)
```

The first scan should match only documentation statements explaining that those APIs are absent. The second scan requires human review. The `find` command should return nothing intended for publication.

Compile locally in MetaEditor, then commit only the public package:

```bash
git add README.md LICENSE .gitignore MQL4/Experts/SMC_Pro_Public_Demo.mq4 images/public-demo-preview.png docs/
git diff --cached --stat
git diff --cached
git commit -m "Add clean-room SMC Pro public interface demo"
git push origin main
```

## Suggested repository metadata

**Description**

`Clean-room MT4 interface demo for a private SMC analysis, research, dataset, and execution platform. Synthetic UI only; no strategy or trading logic.`

**Topics**

`mql4`, `metatrader4`, `algorithmic-trading`, `smart-money-concepts`, `trading-dashboard`, `quant-research`, `machine-learning`, `portfolio-project`

## Suggested release tag

`public-demo-v1.0.0`

Do not attach any `.ex4` until the source has compiled locally and the compiled file has been tested on a demo terminal. Publishing source only is safer for the first release.
