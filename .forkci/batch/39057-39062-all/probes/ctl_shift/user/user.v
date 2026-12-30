module user

import draw.room

const bits = 1 << room.limit

pub fn text() string {
	s := "${bits} ${1 << room.limit}"
	return s
}
