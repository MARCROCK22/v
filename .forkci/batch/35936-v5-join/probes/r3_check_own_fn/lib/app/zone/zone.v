module zone

import lib.zone

fn own_only() int {
	return zone.number() + 5
}

pub fn next() int {
	return zone.own_only()
}
