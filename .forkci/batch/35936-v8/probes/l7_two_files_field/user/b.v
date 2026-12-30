module user

import draw.zone

pub struct RowsB {
pub:
	plain [zone.limit]u8
}

pub fn size_b() int {
	return RowsB{}.plain.len
}
