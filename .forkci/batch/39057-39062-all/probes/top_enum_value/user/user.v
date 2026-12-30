module user

import draw.zone

enum Level {
	low  = zone.limit
	next
}

pub fn text() string {
	s := "${int(Level.low)} ${int(Level.next)}"
	return s
}
