module calc

pub const apply = apply_fn

fn apply_fn(f fn (int) int, n int) int {
	return f(n) + 1
}
