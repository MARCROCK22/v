module zone

import lib.zone

pub fn made() string {
	o := Named{}
	return '${o.s} ${o.p} ${zone.limit} ${zone.number()} ${int(zone.Level.high)}'
}
