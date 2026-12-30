module user

import draw.room


pub fn text() string {
	list := [][room.limit]u8{len: 2}
	deep := [2][room.limit]u8{}
	s := "${list[1].len} ${deep[1].len} ${sizeof(deep)}"
	return s
}
