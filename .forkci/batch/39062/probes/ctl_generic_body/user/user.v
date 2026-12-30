module user

import draw.room

fn cells[T](value T) int {
	row := [room.limit]T{init: value}
	return row.len + int(sizeof(row))
}

pub fn text() string {
	s := cells(u8(1)).str()
	return s
}
