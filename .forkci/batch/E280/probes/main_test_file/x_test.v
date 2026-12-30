struct Box[T] {
	value T
}

fn first(b ...Box[int]) int {
	if b.len == 0 {
		return 0
	}
	return b[0].value
}

fn test_no_arguments() {
	assert first() == 0
}
