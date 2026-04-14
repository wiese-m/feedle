# feedle

High-performance crypto market data feed handler built with Cython, [picows](https://github.com/tarasko/picows)
and [simdjson](https://github.com/simdjson/simdjson).

## Features

- Nanosecond-precision timestamping (receive, parse)
- Fast JSON parsing via cysimdjson (simdjson bindings)
- Cython-native trade model and exchange parsers

## Installation (Build)

```shell
uv pip install -e .
```

## Usage

See [examples/](examples/).

```shell
uv run -m examples.binance_perp_trades
```
