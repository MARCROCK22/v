module user

import maps.zone

pub fn size_a[T](value T) int {
	return [int(zone.Size.big)]T{}.len * 100 + int(sizeof([int(zone.Size.big)]T))
}
