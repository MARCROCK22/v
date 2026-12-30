module zone

import lib.zone

pub const low_twice = zone.limit * 2

pub struct LowOpt {
pub:
	n int = zone.limit
	o Opt
}

pub fn low_limit[T](x T) int {
	return zone.limit + own_limit(x)
}
