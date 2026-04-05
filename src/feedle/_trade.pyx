from libc.stdint cimport int64_t

cdef const int64_t MS_TO_NS = 1_000_000

cdef class Trade:
    @staticmethod
    cdef Trade from_json(str exchange, int64_t ts_recv, object json_obj):
        cdef Trade trade = Trade.__new__(Trade)
        data = json_obj.at_pointer("/data")
        trade.ts_recv = ts_recv
        trade.exchange = exchange
        trade.symbol = data.at_pointer("/s")
        trade.price = float(data.at_pointer("/p"))
        trade.qty = float(data.at_pointer("/q"))
        trade.is_taker_sell = data.at_pointer("/m")
        trade.id = str(data.at_pointer("/t"))
        trade.ts_execution = data.at_pointer("/T") * MS_TO_NS
        trade.ts_event = data.at_pointer("/E") * MS_TO_NS
        return trade

    cpdef str to_string(self):
        return (
            f"{self.ts_recv}|{self.exchange}|{self.symbol}|"
            f"{self.price}|{self.qty}|{self.is_taker_sell:d}|"
            f"{self.id}|{self.ts_execution}|{self.ts_event}"
        )
