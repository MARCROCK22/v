module user

import draw.room

fn make() [room.limit]int {
	return [room.limit]int{init: index}
}

pub fn text() string {
	cells := make()
	s := "${cells.len} ${cells[room.limit - 1]}"
	return s
}
