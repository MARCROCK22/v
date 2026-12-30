module m

pub fn make[T]() T {
	first := fn () int {
		return 50
	}
	assert first() == 50
	return T{}
}
