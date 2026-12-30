module zone

pub const limit = 4

pub enum Size {
	small = 1
	big   = 4
}

pub struct Row {
	cells [4]u8
}

pub struct Rows {
pub:
	plain [zone.limit]int
	sized [int(zone.Size.big)]int
}

pub fn cells() [zone.limit]int {
	return Rows{}.plain
}
