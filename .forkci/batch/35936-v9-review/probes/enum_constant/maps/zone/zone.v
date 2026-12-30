module zone

pub const limit = Size.big

pub enum Size {
	small = 1
	big   = 4
}

pub struct Row {
pub:
	cells [4]u8
}
