module zone

import lib.zone

pub fn made() string {
	o := Outer{}
	return '${o.n} ${o.f} ${int(o.e)} ${zone.limit} ${zone.number()} ${int(zone.Level.high)}'
}
