module user

import draw.room


pub fn text() string {
	mut table := map[string][room.limit]u8{}
	table["a"] = [room.limit]u8{}
	s := table["a"].len.str()
	return s
}
