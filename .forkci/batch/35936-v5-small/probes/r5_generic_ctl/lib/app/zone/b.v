module zone

import lib.zone as low

pub fn made() string {
	o := Box[string]{
		v: 'x'
	}
	return '${o.v} ${o.n} ${o.f} ${int(o.e)} ${low.limit} ${low.number()} ${int(low.Level.high)}'
}
