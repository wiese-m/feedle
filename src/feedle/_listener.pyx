from cysimdjson import JSONParser
from picows.picows cimport WSListener, WSTransport, WSFrame
from libc.stdint cimport int64_t

from feedle._trade cimport Trade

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

cdef class ClientListener(WSListener):
    cdef:
        object _callback
        object _parser

    def __init__(self, callback):
        self._callback = callback
        self._parser = JSONParser()

    cpdef on_ws_frame(self, WSTransport transport, WSFrame frame):
        cdef int64_t ts_recv = now_nanos()
        json_obj = self._parser.parse(frame.get_payload_as_bytes())
        cdef Trade trade = Trade.from_json("binance-perp", ts_recv, json_obj)
        self._callback(trade)
