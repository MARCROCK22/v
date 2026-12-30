module shapes

pub const limit = 4

pub enum Size {
	small = 1
	big   = 4
}

pub struct Row {
	cells [4]u8
}

pub const wide = 6

pub enum Side {
	right = 1
	left  = 3
}
