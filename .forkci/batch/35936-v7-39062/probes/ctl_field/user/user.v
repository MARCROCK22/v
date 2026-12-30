module user

import draw.room

struct Row {
	cells [room.limit]u8
	long  [room.limit + 1]u8
}

pub fn text() string {
	row := Row{}
	s := "${row.cells.len} ${row.long.len} ${sizeof(Row)}"
	return s
}
