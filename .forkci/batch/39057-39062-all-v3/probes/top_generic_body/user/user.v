module user

import draw.zone

fn cells[T](value T) int {
	row := [zone.limit]T{init: value}
	return row.len + int(sizeof(row))
}

pub fn text() string {
	s := cells(u8(1)).str()
	return s
}
