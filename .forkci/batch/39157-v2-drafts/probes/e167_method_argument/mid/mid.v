module mid

pub struct Box[T] {
pub:
	v T
}

pub interface Reader[T] {
	read(b Box[T]) T
}

pub struct A {
pub:
	x int
}

pub fn (a A) read(b Box[int]) int {
	return a.x + b.v
}

pub fn read[T](r Reader[T], v T) T {
	return r.read(Box[T]{ v: v })
}
