module m

fn first() int {
	return 3
}

fn add(a int, b int) int {
	return a + b
}

pub struct Box {
pub:
	n int = add(first(), 1)
}
