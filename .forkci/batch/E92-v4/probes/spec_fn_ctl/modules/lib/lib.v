module lib

pub fn used() int {
	return 1
}

spec fn small(x u32) bool {
	return x < 100
}

fn three() int {
	return int(same(3))
}

fn same(x u32) u32
	requires small(x) {
	return x
}

pub fn unused() int {
	return three()
}
