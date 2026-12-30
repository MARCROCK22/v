module lib

pub fn used() int {
	return 1
}

// it's three, as in the spec
fn three() int {
	return 3
}

pub fn unused() int {
	return three()
}
