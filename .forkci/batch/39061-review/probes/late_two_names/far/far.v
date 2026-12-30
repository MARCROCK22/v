module far

import draw.shapes as zone
import tools as other

pub fn same[T](value T) T {
	return value
}

pub fn count() int {
	return zone.count() * other.count()
}
