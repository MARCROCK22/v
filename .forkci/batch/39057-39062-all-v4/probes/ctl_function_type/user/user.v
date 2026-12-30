module user

import draw.room

type Take = fn (cells [room.limit]u8) int

fn take(cells [room.limit]u8) int {
	return cells.len
}

pub fn text() string {
	run := Take(take)
	s := run([room.limit]u8{}).str()
	return s
}
