module lib

pub fn used() int {
	return 1
}

// three is special: it inspects the specs
fn three() int {
	return 3
}

pub fn unused() int {
	return three()
}
