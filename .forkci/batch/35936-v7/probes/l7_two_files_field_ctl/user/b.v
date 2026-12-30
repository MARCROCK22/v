module user

import draw.other

pub struct RowsB {
pub:
	plain [other.limit]u8
}

pub fn size_b() int {
	return RowsB{}.plain.len
}
