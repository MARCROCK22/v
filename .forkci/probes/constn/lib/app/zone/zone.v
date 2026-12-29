module zone

import lib.zone

pub const limit = 77

fn show(n int) string {
	return n.str()
}

pub fn report() string {
	return show(zone.limit) + " " + show(limit) + " ${zone.limit} ${limit} ${zone.limit + 1}"
}
