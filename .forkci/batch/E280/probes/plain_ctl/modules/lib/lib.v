module lib


pub fn used() int {
	return 1
}

pub fn unused(b ...int) int {
	return b[0]
}
