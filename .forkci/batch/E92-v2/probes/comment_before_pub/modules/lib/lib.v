module lib

pub fn used() int {
	return 1
}

// unused is the opposite of the spec
pub fn unused() int {
	return three()
}
// see the spec
fn three() int {
	return 3
}
