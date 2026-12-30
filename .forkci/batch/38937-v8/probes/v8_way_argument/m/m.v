module m

pub const size = 3

pub fn apply(f fn (int) int, n int) int {
	return f(n)
}

pub struct Box {
pub:
	v int = apply(fn (n int) int {
		return n + size
	}, 4)
}
