module user

import draw.room

const size = room.limit * 2
const more = size + room.limit

pub fn text() string {
	s := [size]u8{}.len.str() + " " + [more]u8{}.len.str() + " " + more.str()
	return s
}
