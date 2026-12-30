module zone

import lib.zone as low

pub fn made() string {
	o := Outer{}
	return '${o.n} ${o.f} ${int(o.e)} ${low.limit} ${low.number()} ${int(low.Level.high)}'
}
