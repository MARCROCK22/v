module zone

import lib.zone

pub fn made() string {
	o := Opt{
		n: 1
	}
	return '${o.n} ${o.f} ${int(o.e)} ${zone.limit} ${zone.number()} ${int(zone.Level.high)}'
}
