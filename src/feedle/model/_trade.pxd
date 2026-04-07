from libc.stdint cimport int64_t

cdef class Trade:
    cdef:
        readonly int64_t ts_recv
        readonly str exchange
        readonly str symbol
        readonly double price
        readonly double qty
        readonly bint is_taker_sell
        readonly str id
        readonly int64_t ts_execution
        readonly int64_t ts_event
        public int64_t ts_parsed

    cpdef str to_string(self)
