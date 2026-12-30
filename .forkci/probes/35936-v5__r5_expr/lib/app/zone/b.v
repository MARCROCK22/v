module zone

import lib.zone

pub fn made() string {
	o := Sum{}
	return '${o.n} ${o.l[0]} ${o.l[1]} ${zone.limit} ${zone.number()} ${int(zone.Level.high)}'
}
