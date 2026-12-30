@[generated]
module shapes

pub struct generic {
pub:
	s int
}

pub fn make(n int) generic {
	return generic{n}
}

pub fn id[T](v T) T {
	return v
}

pub fn twice(n int) int {
	return id(id(make(n))).s * 2
}
