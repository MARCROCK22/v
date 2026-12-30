module zone

import lib.zone

fn half(n int) !int {
	return n / 2
}

pub fn next() int {
	half(zone.number())
	return 3
}
