module zone

import lib.zone as low

pub fn made() string {
	l := []Opt{len: 2}
	o := l[1]
	return '${o.n} ${o.f} ${int(o.e)} ${low.limit} ${low.number()} ${int(low.Level.high)}'
}
