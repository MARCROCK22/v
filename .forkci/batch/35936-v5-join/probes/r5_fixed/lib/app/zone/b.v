module zone

import lib.zone

pub fn made() string {
	o := Row{}
	return '${o.r} ${o.t[0]} ${zone.limit} ${zone.number()} ${int(zone.Level.high)}'
}
