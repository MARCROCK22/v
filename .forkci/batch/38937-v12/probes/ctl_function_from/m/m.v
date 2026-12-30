module m

fn from(n int) int {
	return n * 2
}

fn zero() int {
	return 1
}

pub struct Box {
pub:
	k int
	v int = from(2) + zero()
}
