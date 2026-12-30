module m

pub fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		f := twice
		return f(n)
	}
}
