module m

pub const max = u64(0xffffffffffffffff)
pub const high = u64(1) << 63
pub const half = max >> 1
pub const third = max / 3
pub const rest = max % 1000
pub const low = max & 0xff
pub const near = max - 1
