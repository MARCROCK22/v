module user

import draw.zone

struct Box[T] {
mut:
	row [zone.limit]T
}

pub fn text() string {
	box := Box[u8]{}
	s := "${box.row.len} ${sizeof(Box[u8])}"
	return s
}
