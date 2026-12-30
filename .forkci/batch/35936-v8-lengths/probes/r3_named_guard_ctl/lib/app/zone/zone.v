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
	if sky := maybe() {
		return sky
	}
	return 0
}

pub fn low_number() int {
	return sky.number()
}
