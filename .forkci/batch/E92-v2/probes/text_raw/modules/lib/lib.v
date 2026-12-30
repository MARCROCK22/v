module lib

pub fn used() int {
	return 1
}

const words = r'spec interface S'

fn three() int {
	return words.len - 13
}

pub fn unused() int {
	return three()
}
