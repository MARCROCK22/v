module calc

pub const plus = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() int {
	return plus(1)
}
