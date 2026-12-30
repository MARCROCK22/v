module over

import draw.shapes as zone

pub fn change[T](value T) T {
	mut changed := value
	changed.label += "!"
	return changed
}

pub fn count() int {
	return zone.count()
}
