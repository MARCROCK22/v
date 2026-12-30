module calc

pub fn inc(n int) int {
	return add_thousand(n)
}

fn add_thousand(n int) int {
	return n + 1000
}
