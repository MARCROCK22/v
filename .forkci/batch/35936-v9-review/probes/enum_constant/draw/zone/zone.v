module zone

pub const limit = Size.big

pub enum Size {
	small = 1
	big   = 2
}

pub struct Row {
pub:
	cells [2]u8
}
