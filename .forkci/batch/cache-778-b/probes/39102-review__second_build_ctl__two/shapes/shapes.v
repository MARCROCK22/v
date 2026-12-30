@[generated]
module shapes

pub struct Common {
pub:
	s int
}

pub fn make(n int) Common {
	return Common{n}
}

pub fn id[T](v T) T {
	return v
}

pub fn twice(n int) int {
	return id(id(make(n))).s * 2
}
