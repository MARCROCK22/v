module user

import draw.room

enum Level {
	low  = room.limit
	next
}

pub fn text() string {
	s := "${int(Level.low)} ${int(Level.next)}"
	return s
}
