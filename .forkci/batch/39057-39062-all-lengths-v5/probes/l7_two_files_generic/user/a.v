module user

import maps.zone

pub fn size_a[T](value T) int {
	return [zone.limit]T{}.len * 100 + int(sizeof([zone.limit]T))
}
