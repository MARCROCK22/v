module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](list []T) T {
	mut best := list[0]
	for item in list {
		if item < best {
			best = item
		}
	}
	return best
}
