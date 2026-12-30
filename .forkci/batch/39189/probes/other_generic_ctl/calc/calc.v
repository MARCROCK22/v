module calc

pub fn same(n int) int {
	return same_value[int](n)
}

fn same_value[T](v T) T {
	return v
}
