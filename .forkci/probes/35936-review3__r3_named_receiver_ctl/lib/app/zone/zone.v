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

pub fn (sky Area) size() int {
	return sky.n
}

pub fn next() int {
	return Area{}.size()
}

pub fn low_number() int {
	return sky.number()
}
