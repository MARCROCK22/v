module lib

pub fn used() int {
	return 1
}

pub fn first[T](x T) T {
	// @LOCATION
	return x
}

pub fn second[T](x T) T {
	return x
}
