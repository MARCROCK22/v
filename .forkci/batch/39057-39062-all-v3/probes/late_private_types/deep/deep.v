module deep

import draw.shapes as zone

pub fn next[T](value T) T {
	mut c := value
	read := fn [value] () T {
		return value
	}
	c = read()
	c.n += zone.count()
	return c
}
