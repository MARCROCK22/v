module m

pub const size = 3

@[params]
pub struct Box {
pub:
	v fn (int) int = fn (n int) int {
		return n + size
	}
}

pub fn run(b Box) int {
	return b.v(4)
}
