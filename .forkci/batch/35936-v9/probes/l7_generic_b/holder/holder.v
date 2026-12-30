module holder

import draw.zone

pub struct Box[T] {
pub:
	data [zone.limit]T
}

pub fn made[T](value T) [zone.limit]T {
	return Box[T]{}.data
}
