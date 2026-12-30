module user

import draw.room

type Row = [room.limit]u8

pub fn text() string {
	row := Row([room.limit]u8{})
	s := "${row.len} ${sizeof(Row)}"
	return s
}
