module lib

pub fn used() int {
	return 1
}

pub fn first[T](x T) T {
	name := r'no ${@LOCATION}'
	return if name.len == 15 { x } else { T(0) }
}
