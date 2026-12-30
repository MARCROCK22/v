module m

const double = twice

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v fn (int) int = double
}
