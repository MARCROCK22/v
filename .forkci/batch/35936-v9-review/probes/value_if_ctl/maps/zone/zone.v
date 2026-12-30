module zone

pub const limit = if sizeof(int) == 4 { 4 } else { 4 }

pub enum Size {
	small = 1
	big   = 4
}

pub struct Row {
pub:
	cells [4]u8
}
