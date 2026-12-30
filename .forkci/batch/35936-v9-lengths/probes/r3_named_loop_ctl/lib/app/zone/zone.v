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
	mut sum := 0
	for sky in [1, 2] {
		sum += sky
	}
	return sum
}

pub fn low_number() int {
	return sky.number()
}
