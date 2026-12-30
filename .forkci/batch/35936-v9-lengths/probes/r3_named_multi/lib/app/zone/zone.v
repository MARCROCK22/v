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
	zone, other := pair()
	return zone + other
}

pub fn low_number() int {
	return zone.number()
}
