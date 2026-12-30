module zone

import lib.zone as low

pub fn made() string {
	q := Outer{}
	o := q.p
	return '${q.o.n} ${q.o.f} ${int(q.o.e)} ${o.n} ${o.f} ${int(o.e)} ${low.limit} ${low.number()} ${int(low.Level.high)}'
}
