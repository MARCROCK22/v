module user

import draw.room


pub fn text() string {
	deep := [room.limit][room.twice]u8{}
	s := "${deep.len} ${deep[0].len}"
	return s
}
