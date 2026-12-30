module m

const size = 3

fn twice(n int) int {
	return n * 2
}

pub fn make[T]() T {
	return T{}
}

pub fn list[T]() []T {
	return []T{len: 1}
}
