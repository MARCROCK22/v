module zone

pub const limit = 77
pub const own_twice = zone.limit * 2

pub struct Opt {
pub:
	n int = zone.limit
}

pub fn own_limit[T](x T) int {
	return zone.limit
}
