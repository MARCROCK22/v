module zone

import lib.zone as low

pub fn made() string {
	return '${sum()} ${low.limit} ${low.number()} ${int(low.Level.high)}'
}
