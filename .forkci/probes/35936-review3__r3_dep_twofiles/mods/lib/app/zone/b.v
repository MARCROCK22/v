module zone

import lib.zone

pub fn low_limit[T](x T) int {
	return zone.limit * 10 + own_limit(x)
}
