module user

import draw.zone

pub fn size_b[T](value T) int {
	return [zone.limit]T{}.len * 100 + int(sizeof([zone.limit]T))
}
