module m

pub const size = 3

pub struct Box {
pub:
	v fn (int) int = fn (n int) int {
		return n + size
	}
}

pub struct Outer {
pub:
	box Box = Box{}
	n int = 1
}
