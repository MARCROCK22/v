module zone

import lib.zone

pub fn made() string {
	o := Box[string]{
		v: 'x'
	}
	return '${o.v} ${o.n} ${o.f} ${int(o.e)} ${zone.limit} ${zone.number()} ${int(zone.Level.high)}'
}
