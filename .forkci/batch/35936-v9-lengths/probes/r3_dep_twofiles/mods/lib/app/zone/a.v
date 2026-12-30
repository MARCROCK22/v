module zone

pub const limit = 7

pub struct Own {
pub:
	n int = zone.limit
}

pub fn own_limit[T](x T) int {
	return zone.limit
}
