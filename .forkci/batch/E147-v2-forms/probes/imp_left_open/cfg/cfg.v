module cfg

pub const size = 5
pub const low = -5
pub const i8v = i8(-5)
pub const i16v = i16(300)
pub const i32v = i32(-70000)
pub const intv = int(7)
pub const i64v = i64(5000000000)
pub const i64s = i64(5)
pub const u8v = u8(5)
pub const u16v = u16(65535)
pub const u32v = u32(4000000000)
pub const u64v = u64(0xffffffffffffffff)
pub const u64s = u64(6)
pub const usz = usize(9)
pub const isz = isize(-9)
pub const fl = f64(5)
pub const half = f64(size) / 2
pub const quad = doubled * 2
pub const doubled = size * 2
pub const diff = size - 7
pub const neg = -size
pub const inv = ~size
pub const shl = size << 3
pub const masked = size & 4
pub const cube = size ** 3
pub const rest = size % 3
pub const large = doubled > 9
pub const listed = size in [1, 5]
pub const sum3 = u8v + 1
pub const same = u8v
pub const nested = i64(u8v)
pub const ratio = 1.5
pub const triple = ratio * 2

type Num = int

enum Level {
	low
	high
}

fn make() int {
	return 5
}

pub const made = make()
pub const aliased = Num(5)
pub const rune_of = rune(97)
pub const level = int(Level.high)
pub const single = f32(1.5)
pub const cut = int(5.7)
