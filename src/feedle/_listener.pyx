from cysimdjson import JSONParser
from picows.picows cimport WSListener, WSTransport, WSFrame
from libc.stdint cimport int64_t

from feedle.model._trade cimport Trade
from feedle.parser._base cimport Parser

from feedle.parser._binance cimport BinanceParser

cdef extern from "time.h":
    int CLOCK_REALTIME
    struct timespec:
        long tv_sec
        long tv_nsec
    int clock_gettime(int clk_id, timespec* tp)

cdef inline int64_t now_nanos() noexcept:
    cdef timespec ts
    clock_gettime(CLOCK_REALTIME, &ts)
    return <int64_t>ts.tv_sec * 1_000_000_000 + ts.tv_nsec

cdef class _ClientListener(WSListener):
    cdef:
        str exchange_name
        object _callback
        Parser _parser
        object _json_parser

    def __cinit__(self, str exchange_name, object callback):
        self._callback = callback
        self.exchange_name = exchange_name
        self._json_parser = JSONParser()

    cpdef on_ws_frame(self, WSTransport transport, WSFrame frame):
        cdef int64_t ts_recv = now_nanos()
        cdef Trade trade = self._parser.parse_trade(ts_recv, frame.get_payload_as_bytes())
        trade.ts_parsed = now_nanos()
        self._callback(trade)

cdef class BinanceListener(_ClientListener):
    def __cinit__(self, str exchange_name, object callback):
        self._parser = BinanceParser(self.exchange_name, self._json_parser)
