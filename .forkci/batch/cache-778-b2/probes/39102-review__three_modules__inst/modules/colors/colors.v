@[generated]
module colors

pub struct generic {
pub:
	c int
}

pub fn make(n int) generic {
	return generic{n}
}

pub fn id[T](v T) T {
	return v
}

pub fn twice(n int) int {
	return id(id(make(n))).c * 2
}
