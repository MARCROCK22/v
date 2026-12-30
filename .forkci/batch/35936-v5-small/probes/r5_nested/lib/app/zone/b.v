module zone

import lib.zone

pub fn made() string {
	q := Outer{}
	o := q.p
	return '${q.o.n} ${q.o.f} ${int(q.o.e)} ${o.n} ${o.f} ${int(o.e)} ${zone.limit} ${zone.number()} ${int(zone.Level.high)}'
}
