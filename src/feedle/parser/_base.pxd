from libc.stdint cimport int64_t
from feedle.model._trade cimport Trade

cdef class Parser:
    cdef:
        str exchange
        object json_parser

    cdef Trade parse_trade(self, int64_t ts_recv, bytes msg)
