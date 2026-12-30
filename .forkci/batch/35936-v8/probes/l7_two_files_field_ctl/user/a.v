module user

import maps.zone

pub struct RowsA {
pub:
	plain [zone.limit]u8
}

pub fn size_a() int {
	return RowsA{}.plain.len
}
