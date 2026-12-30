module lib

pub fn used() int {
	return 1
}

fn three() int {
	return 3
}

pub fn unused() int {
	return three()
}

pub fn first[T](x T) T {
	return x
}
