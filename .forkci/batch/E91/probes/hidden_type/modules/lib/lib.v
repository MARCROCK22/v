module lib

struct Hidden[T] {
	value T
}

fn hidden() (Hidden[int], int) {
	return Hidden[int]{1}, 2
}

pub fn used() int {
	return 1
}

pub fn unused() int {
	a, b := hidden()
	return a.value + b
}
