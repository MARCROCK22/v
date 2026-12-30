module cfg

pub type Num = int

pub const size = 5
pub const flags = 5
pub const doubled = size * 2
pub const level = u8(5)
pub const ratio = 1.5
pub const minus = -5
pub const hex = 0x10
pub const big = 1_000_000
pub const on = true
pub const name = 'x'

pub fn make() int {
	return 5
}

pub const made = make()
