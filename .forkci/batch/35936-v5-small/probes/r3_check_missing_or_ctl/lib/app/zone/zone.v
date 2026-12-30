module zone

import lib.zone as low

fn half(n int) !int {
	return n / 2
}

pub fn next() int {
	half(low.number())
	return 3
}
