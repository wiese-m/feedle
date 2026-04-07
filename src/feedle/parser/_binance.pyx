from libc.stdint cimport int64_t
from feedle.parser._base cimport Parser
from feedle.model._trade cimport Trade

cdef const int64_t MS_TO_NS = 1_000_000

cdef class BinanceParser(Parser):
    def __cinit__(self, str exchange, object json_parser):
        self.exchange = exchange
        self.json_parser = json_parser

    cdef Trade parse_trade(self, int64_t ts_recv, bytes msg):
        cdef Trade trade = Trade.__new__(Trade)
        json_obj = self.json_parser.parse(msg)
        data = json_obj.at_pointer("/data")
        trade.ts_recv = ts_recv
        trade.exchange = self.exchange
        trade.symbol = data.at_pointer("/s")
        trade.price = float(data.at_pointer("/p"))
        trade.qty = float(data.at_pointer("/q"))
        trade.is_taker_sell = data.at_pointer("/m")
        trade.id = str(data.at_pointer("/t"))
        trade.ts_execution = data.at_pointer("/T") * MS_TO_NS
        trade.ts_event = data.at_pointer("/E") * MS_TO_NS
        return trade
