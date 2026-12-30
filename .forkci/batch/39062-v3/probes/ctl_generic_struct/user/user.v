module user

import draw.room

struct Box[T] {
mut:
	row [room.limit]T
}

pub fn text() string {
	box := Box[u8]{}
	s := "${box.row.len} ${sizeof(Box[u8])}"
	return s
}
