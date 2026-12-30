module user

import draw.room


pub fn text() string {
	s := [room.limit * 2 + 1]u8{}.len.str() + " " + [1 + room.limit]u8{}.len.str()
	return s
}
