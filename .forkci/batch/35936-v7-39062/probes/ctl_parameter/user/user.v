module user

import draw.room

fn size(cells [room.limit]int) int {
	return cells.len
}

pub fn text() string {
	s := size([room.limit]int{}).str()
	return s
}
