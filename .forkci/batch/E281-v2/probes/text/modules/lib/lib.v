module lib

pub fn used() int {
	return 1
}

pub fn first[T](x T) T {
	name := 'no @LOCATION'
	return if name.len > 0 { x } else { x }
}
