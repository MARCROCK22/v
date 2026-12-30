module zone

pub const limit = int(C.PROBE_TWO)

pub enum Size {
	small = 1
	big   = 3
}

pub struct Row {
	cells [2]u8
}
