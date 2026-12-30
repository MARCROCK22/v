module zone

pub const limit = 5
pub const wide = u64(6)
pub const twice = limit * 2

pub enum Size {
	small = 1
	big   = 50
	next
}
