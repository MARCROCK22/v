module zone

import zone

fn own_only() int {
	return 5
}

pub fn next() int {
	return zone.own_only() + zone.number()
}
