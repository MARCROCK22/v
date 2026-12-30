module lib

pub fn used() int {
	return 1
}

pub fn first(x int) int {
	// @LOCATION is the place
	f := fn (n int) int {
		return n + 1
	}
	return f(x) - 1
}
