module boxes

pub struct Box {
pub:
	n int = add_ten(1)
}

fn add_ten(n int) int {
	return n + 10
}
