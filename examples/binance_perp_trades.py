import asyncio

import aiohttp
from feedle._listener import BinanceListener
from feedle.model._trade import Trade
from picows import ws_connect


async def fetch_active_symbols() -> list[str]:
    url = "https://fapi.binance.com/fapi/v1/exchangeInfo"
    async with aiohttp.ClientSession() as session:
        async with session.get(url) as response:
            response.raise_for_status()
            data = await response.json()
    symbols = [
        s["symbol"].lower()
        for s in data["symbols"]
        if s["contractType"] == "PERPETUAL" and s["status"] == "TRADING"
    ]
    return symbols


def callback(trade: Trade) -> None:
    print(trade.to_string())
    # print(trade.ts_parsed - trade.ts_recv)


async def main() -> None:
    symbols = await fetch_active_symbols()
    symbols = symbols[:400]
    streams = "/".join(f"{symbol.lower()}@trade" for symbol in symbols)
    url = f"wss://fstream.binance.com/stream?streams={streams}"
    transport, listener = await ws_connect(
        lambda: BinanceListener("binance-perp", callback),
        url,
    )
    await transport.wait_disconnected()
    print("Connection closed.")


if __name__ == "__main__":
    asyncio.run(main())
