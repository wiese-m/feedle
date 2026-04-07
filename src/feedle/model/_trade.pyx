cdef class Trade:
    cpdef str to_string(self):
        return (
            f"{self.ts_recv}|{self.exchange}|{self.symbol}|"
            f"{self.price}|{self.qty}|{self.is_taker_sell:d}|"
            f"{self.id}|{self.ts_execution}|{self.ts_event}|{self.ts_parsed}"
        )
