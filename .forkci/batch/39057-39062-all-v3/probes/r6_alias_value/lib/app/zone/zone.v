module zone

import lib.other as zone

pub const limit = 7



pub fn made() string {
	a := [zone.limit]int{}
	b := [zone.limit + 1]int{}
	c := [limit]int{}
	return '${a.len} ${b.len} ${c.len}'
}
