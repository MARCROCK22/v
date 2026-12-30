module zone

import lib.other as zone

pub const limit = 7

fn far(x [zone.wide]int) [zone.limit]int {
	mut r := [zone.limit]int{}
	r[0] = x[5]
	return r
}

pub fn made() string {
	mut x := [zone.wide]int{}
	x[5] = 3
	r := far(x)
	return '${r[0]} ${r.len}'
}
