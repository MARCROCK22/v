module zone

import lib.zone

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
	for zone in [1, 2] {
		sum += zone
	}
	return sum
}

pub fn low_number() int {
	return zone.number()
}
