module user

import draw.zone

pub fn size_b[T](value T) int {
	return [int(zone.Size.big)]T{}.len * 100 + int(sizeof([int(zone.Size.big)]T))
}
