module m

fn first() int {
	return 50
}

pub fn make[T]() T {
	assert first() == 50
	return T{}
}
