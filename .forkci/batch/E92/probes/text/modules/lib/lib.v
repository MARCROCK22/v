module lib

pub fn used() int {
	return 1
}

const words = 'spec fn small(x u32) bool'

fn three() int {
	return words.len - 22
}

pub fn unused() int {
	return three()
}
