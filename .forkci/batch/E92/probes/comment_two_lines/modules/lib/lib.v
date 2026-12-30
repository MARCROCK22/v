module lib

pub fn used() int {
	return 1
}

// three follows the spec
// of the numbers
fn three() int {
	return 3
}

pub fn unused() int {
	return three()
}
