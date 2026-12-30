module user

import draw.zone

pub struct Pair {
pub:
	a [zone.limit]u8
	b zone.Row
}

pub fn make() [zone.limit]u8 {
	return zone.make()
}

pub fn size[T](value T) int {
	return int(sizeof(T)) + zone.limit
}
