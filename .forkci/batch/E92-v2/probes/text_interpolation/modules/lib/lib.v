module lib

pub fn used() int {
	return 1
}

fn words(n int) string {
	return 'spec fn ${n}'
}

fn three() int {
	return words(1).len - 6
}

pub fn unused() int {
	return three()
}
