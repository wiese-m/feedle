class Trade:
    ts_recv: int
    exchange: str
    symbol: str
    price: float
    qty: float
    is_taker_sell: bool
    id: str
    ts_execution: int
    ts_event: int
    ts_parsed: int

    def to_string(self) -> str: ...
