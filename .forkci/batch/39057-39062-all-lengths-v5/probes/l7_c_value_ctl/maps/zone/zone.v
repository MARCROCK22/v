module zone

pub const limit = int(C.PROBE_FOUR)

pub enum Size {
	small = 1
	big   = 4
}

pub struct Row {
	cells [4]u8
}
