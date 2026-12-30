module zone

import unit

pub const limit = unit.size * 2

pub enum Size {
	small = 1
	big   = 4
}

pub struct Row {
pub:
	cells [4]u8
}
