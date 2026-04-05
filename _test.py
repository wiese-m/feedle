import asyncio

from feedle._listener import ClientListener
from picows import ws_connect

from feedle._trade import Trade


def callback(trade: Trade) -> None:
    print(trade.to_string())


async def main() -> None:
    transport, listener = await ws_connect(
        lambda: ClientListener(callback),
        "wss://fstream.binance.com/stream?streams=btcusdt@trade",
    )
    await transport.wait_disconnected()
    print("Connection closed.")


if __name__ == "__main__":
    asyncio.run(main())
