module m

fn add_ten(n int) int {
	return n + 10
}

pub struct Box {
pub:
	n int = add_ten(1)
}
