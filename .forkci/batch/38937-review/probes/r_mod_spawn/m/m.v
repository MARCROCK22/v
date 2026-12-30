module m

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v thread int = spawn twice(2)
}
