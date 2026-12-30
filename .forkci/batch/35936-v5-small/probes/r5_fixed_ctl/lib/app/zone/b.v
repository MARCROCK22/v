module zone

import lib.zone as low

pub fn made() string {
	o := Row{}
	return '${o.r} ${o.t[0]} ${low.limit} ${low.number()} ${int(low.Level.high)}'
}
