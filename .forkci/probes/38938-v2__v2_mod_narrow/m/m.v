module m

pub const all = ~u8(0)
pub const b200 = u8(200)
pub const sum = b200 + b200
pub const all32 = ~u32(0)
pub const over32 = u64(~u32(0)) + 1
pub const from8 = int(~u8(0)) - 1
pub const neg8 = i8(-8)
pub const shifted = neg8 >> 1
pub const halved = -7 / 2
pub const rest = -9 % 5
