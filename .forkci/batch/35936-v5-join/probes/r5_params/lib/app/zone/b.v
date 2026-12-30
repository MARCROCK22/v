module zone

import lib.zone

pub fn made() string {
	return '${sum()} ${zone.limit} ${zone.number()} ${int(zone.Level.high)}'
}
