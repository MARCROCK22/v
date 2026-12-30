module zone

pub const limit = 7
pub const wide = u64(8)
pub const twice = limit * 2

pub enum Size {
	small = 1
	big   = 70
	next
}
