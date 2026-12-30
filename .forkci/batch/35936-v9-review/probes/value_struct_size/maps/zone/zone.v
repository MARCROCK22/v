module zone

pub const limit = int(sizeof(Row))

pub enum Size {
	small = 1
	big   = 4
}

pub struct Row {
pub:
	cells [4]u8
}
