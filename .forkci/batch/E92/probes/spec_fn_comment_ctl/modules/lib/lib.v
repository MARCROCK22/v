module lib

pub fn used() int {
	return 1
}

// it's the spec
fn four() int {
	return 4
}

const a = 'the spec'

spec /* a rule */ fn small(x u32) bool {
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
