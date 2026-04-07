cdef class Parser:
    cdef Trade parse_trade(self, int64_t ts_recv, bytes msg):
        raise NotImplementedError
