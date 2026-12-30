module m

pub const m64 = u64(0xffffffffffffffff)
pub const top = int(m64 >> 60)
pub const half = i64(m64 >> 1)
pub const part = u32(m64 >> 40)
