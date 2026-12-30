module lib

pub fn used() int {
	return 1
}

// Reader is the reader of the spec
interface Reader {
	read() int
}

fn three() int {
	return 3
}

pub fn unused() int {
	return three()
}
