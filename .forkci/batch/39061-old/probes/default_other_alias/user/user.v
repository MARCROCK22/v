module user

import a.conf

pub struct Item {
pub:
	n int        = conf.limit
	l conf.Level = conf.Level.high
	x []int      = [conf.limit]
	r [conf.limit]u8
}
