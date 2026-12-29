module zone

fn same[T](value T) T {
	return value
}

fn test_next() {
	assert same(next()) == 4
}
