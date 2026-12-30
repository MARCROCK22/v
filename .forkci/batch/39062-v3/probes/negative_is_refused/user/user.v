module user

import draw.zone

pub fn text() string {
	row := [zone.limit]u8{}
	return row.len.str()
}
