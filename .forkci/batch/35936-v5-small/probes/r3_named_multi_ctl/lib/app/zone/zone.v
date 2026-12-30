module zone

import lib.sky

pub struct Area {
pub:
	n int = 6
}

fn pair() (int, int) {
	return 1, 2
}

fn maybe() ?int {
	return 7
}

pub fn next() int {
	sky, other := pair()
	return sky + other
}

pub fn low_number() int {
	return sky.number()
}
