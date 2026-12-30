@[generated]
module colors

pub struct Common {
pub:
	c int
}

pub fn make(n int) Common {
	return Common{n}
}

pub fn id[T](v T) T {
	return v
}

pub fn twice(n int) int {
	return id(id(make(n))).c * 2
}
