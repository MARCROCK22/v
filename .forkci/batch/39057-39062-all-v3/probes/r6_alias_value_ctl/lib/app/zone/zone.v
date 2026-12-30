module zone

import lib.other as low

pub const limit = 7



pub fn made() string {
	a := [low.limit]int{}
	b := [low.limit + 1]int{}
	c := [limit]int{}
	return '${a.len} ${b.len} ${c.len}'
}
