module value

pub interface Box[T] {
	get() T
}

pub struct A {
pub:
	x int
}

pub fn (a A) get() int {
	return a.x
}
