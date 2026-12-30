module zone

import lib.zone

pub fn made() string {
	l := []Opt{len: 2}
	o := l[1]
	return '${o.n} ${o.f} ${int(o.e)} ${zone.limit} ${zone.number()} ${int(zone.Level.high)}'
}
