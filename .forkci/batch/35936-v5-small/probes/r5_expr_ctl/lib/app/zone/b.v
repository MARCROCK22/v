module zone

import lib.zone as low

pub fn made() string {
	o := Sum{}
	return '${o.n} ${o.l[0]} ${o.l[1]} ${low.limit} ${low.number()} ${int(low.Level.high)}'
}
