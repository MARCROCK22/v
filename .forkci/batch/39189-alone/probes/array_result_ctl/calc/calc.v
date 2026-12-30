module calc

pub fn twice(n int) []int {
	return repeat(n)
}

fn repeat(n int) []int {
	return [n, n]
}
