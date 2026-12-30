module lib

pub fn used() int {
	return 1
}

pub fn first[T](x T) T {
	// it's not @LOCATION, isn't it
	return x
}
