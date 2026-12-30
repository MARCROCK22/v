module geo

struct Part {
	n int = 7
}

pub struct Whole {
	part  Part = $zero(Part)
	extra int  = $zero(int)
}

pub fn make() Whole {
	return Whole{}
}

pub fn (w Whole) total() int {
	return w.part.n + w.extra
}
