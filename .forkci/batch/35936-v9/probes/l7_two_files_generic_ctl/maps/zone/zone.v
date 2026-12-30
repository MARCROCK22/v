module zone

pub const limit = 4

pub enum Size {
	small = 1
	big   = 4
}

pub struct Row {
	cells [4]u8
}
