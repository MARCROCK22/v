module zone

import lib.zone as low

pub fn made() string {
	o := Named{}
	return '${o.s} ${o.p} ${low.limit} ${low.number()} ${int(low.Level.high)}'
}
