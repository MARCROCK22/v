module main

import lib

struct Thing {
	n int
}

struct Mine[A, B] {
	lib.Holder[B]
	a A
}

struct Mid[T] {
	lib.Outer[[]T]
}

fn show[T](m Mid[T]) string {
	return m.names(1) + ' ' + m.names[bool](true)
}

fn main() {
	m := Mine[int, Thing]{}
	println(m.names(1))
	println(m.names[int](1))
	println(m.name())
	d := Mid[Thing]{}
	println(d.names(1))
	println(d.names[int](1))
	println(show(d))
}
