module lib

__global rv_count int

// helper returns the number of the WORD
fn helper() int {
	return 1
}

const base = helper() * 10

pub const twice = base * 2

fn init() {
	rv_count = 5
}

@[inline]
pub fn add(a int) int {
	rv_count += a
	return rv_count
}
