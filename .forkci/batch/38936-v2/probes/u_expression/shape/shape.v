module shape

pub type Num = int
pub type Text = string

pub enum Kind {
	red
	green
}

pub struct Box {
pub:
	n int
}

pub const size = 5
pub const zero = 0
pub const hex = 0x10
pub const big = 1_000_000
pub const on = true
pub const off = false
pub const name = 'x'
pub const path = 'a/b is c'
pub const empty = ''
pub const ratio = 1.5
pub const letter = `a`
pub const newline = `\n`
pub const mode = Kind.red
pub const doubled = size * 2
pub const casted = u8(5)
pub const minus = -5
const hidden = 5

pub fn five() int {
	return 5
}

pub fn use() int {
	return hidden
}

pub const sum = 5 + 7
pub const long_sum = 1 + 2 + 3
pub const joined = 'a' + 'b'
pub const neg_ratio = -1.5
pub const big_ratio = 1e3
pub const maybe = $if on { 2 } $else { 3 }
