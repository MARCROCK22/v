module m

fn make(k int) fn (int) int {
	return fn [k] (n int) int {
		return n + k
	}
}

pub struct Box {
pub:
	k int
	v fn (int) int = make(3)
}
