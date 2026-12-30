module zone

pub const limit = 7
pub const wide = u64(8)
pub const twice = limit * 2

pub struct Row {
pub:
	cells [limit]u8
}

pub fn make() [limit]u8 {
	return [limit]u8{}
}
