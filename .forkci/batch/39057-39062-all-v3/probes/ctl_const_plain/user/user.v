module user

import draw.room

const size = room.limit

pub fn text() string {
	s := [size]u8{}.len.str()
	return s
}
