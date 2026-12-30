module zone

import lib.other as low

pub const limit = 7

fn far(x [low.wide]int) [low.limit]int {
	mut r := [low.limit]int{}
	r[0] = x[5]
	return r
}

pub fn made() string {
	mut x := [low.wide]int{}
	x[5] = 3
	r := far(x)
	return '${r[0]} ${r.len}'
}
