module lib

pub fn used() int {
	return 1
}

pub fn first[T](x T) string {
	// here
	return 'ab'#[..0] + '${@LOCATION}'
}
