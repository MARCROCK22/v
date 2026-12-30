module geo

struct Part {
	n int = 7
}

pub struct Whole {
	part  Part = Part{}
	extra int  = 0
}

pub fn make() Whole {
	return Whole{}
}

pub fn (w Whole) total() int {
	return w.part.n + w.extra
}
