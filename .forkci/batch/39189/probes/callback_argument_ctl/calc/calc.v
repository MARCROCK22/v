module calc

pub fn apply(f fn (int) int, n int) int {
	return apply_fn(f, n)
}

fn apply_fn(f fn (int) int, n int) int {
	return f(n) + 1
}
