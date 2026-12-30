module lib

pub fn used() int {
	return 1
}

/* three returns the number of the spec */
fn three() int {
	return 3
}

pub fn unused() int {
	return three()
}
