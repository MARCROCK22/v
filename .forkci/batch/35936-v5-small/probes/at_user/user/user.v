module user

import lib.app.zone

pub type Row = [zone.limit]u8

pub struct Held {
pub mut:
	data [zone.limit]u8
}

pub fn size(row [zone.limit]u8) int {
	return row.len
}
