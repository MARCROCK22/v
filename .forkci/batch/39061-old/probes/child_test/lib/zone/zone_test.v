module zone

fn same[T](value T) T {
	return value
}

fn test_inner() {
	assert same(inner()).b == 2
	assert Own{}.n == 5
	// this file does not import the child: `zone` is its own module here
	assert [zone.limit]int{}.len == 7
	assert limit == 7
}
