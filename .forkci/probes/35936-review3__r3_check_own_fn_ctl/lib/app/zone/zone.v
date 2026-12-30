module zone

import lib.zone as low

fn own_only() int {
	return low.number() + 5
}

pub fn next() int {
	return zone.own_only()
}
