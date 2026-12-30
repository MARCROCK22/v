module user

import a.zone

pub struct Held {
pub:
	data [zone.limit]u8
}

pub fn size(row [zone.limit]u8) int {
	return row.len
}
