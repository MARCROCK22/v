module user

import draw.room

fn maybe(ok bool) ?[room.limit]u8 {
	if ok {
		return [room.limit]u8{}
	}
	return none
}

pub fn text() string {
	row := maybe(true) or { [room.limit]u8{} }
	s := row.len.str()
	return s
}
