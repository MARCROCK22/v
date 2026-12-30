module lib

pub fn used() int {
	return 1
}

fn three() int {
	// a name of the spec
	f := 3
	return f
}

// the number of the spec
fn four() int {
	return 4
}

pub fn unused() int {
	return three()
}
