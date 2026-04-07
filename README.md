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

```python
import asyncio

from feedle._listener import ClientListener
from picows import ws_connect


def callback(trade):
    print(trade.to_string())


async def main():
    url = "wss://fstream.binance.com/stream?streams=btcusdt@trade"
    transport, listener = await ws_connect(
        lambda: ClientListener(callback),
        url,
    )
    await transport.wait_disconnected()


asyncio.run(main())
```

See [examples/](examples/) for more.

```shell
uv run -m examples.binance_perp_trades
```
