module lib

pub fn used() int {
	return 1
}

struct S {
	spec fn (int) int = double
}

fn double(n int) int {
	return n * 2
}

fn three() int {
	s := S{}
	return s.spec(1) + 1
}

pub fn unused() int {
	return three()
}
