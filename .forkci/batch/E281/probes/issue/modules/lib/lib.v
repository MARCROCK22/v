module lib

pub fn used() int {
	return 1
}

pub fn first[T](x T) T {
	// the caller finds the place with @LOCATION
	return x
}
