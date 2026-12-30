module user

import draw.room


pub fn text() string {
	s := "${sizeof([room.limit]u16)} ${sizeof([room.limit * 2]u8)}"
	return s
}
