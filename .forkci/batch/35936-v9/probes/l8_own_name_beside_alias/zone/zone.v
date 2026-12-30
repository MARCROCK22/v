module zone

pub const limit = 4

pub struct Rows {
pub:
	plain [zone.limit]u8
}

pub fn rows() Rows {
	return Rows{}
}
