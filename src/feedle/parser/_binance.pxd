from libc.stdint cimport int64_t
from feedle.parser._base cimport Parser

from feedle.model._trade cimport Trade

cdef class BinanceParser(Parser):
    cdef Trade parse_trade(self, int64_t ts_recv, bytes msg)