module zone

pub const limit = 7
pub const wide = u64(8)
pub const twice = limit * 2

pub fn own() int {
	row := [zone.limit]u8{}
	return row.len
}
