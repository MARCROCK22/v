module lib

pub fn used() int {
	return 1
}

pub fn text[T](x T) T {
	// not @LOCATION, it's text
	return x
}

pub fn first[T](x T) string {
	return @LOCATION
}
