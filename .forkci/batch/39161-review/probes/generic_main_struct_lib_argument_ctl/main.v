import lib

struct Dot[T] {
	x int
	v T
}

fn (a Dot[T]) + (b Dot[T]) Dot[T] {
	return Dot[T]{
		x: a.x + b.x
		v: a.v
	}
}

fn (a Dot[T]) - (b Dot[T]) Dot[T] {
	return Dot[T]{
		x: a.x - b.x
		v: a.v
	}
}

fn main() {
	a := Dot[lib.Item]{
		x: 1
	}
	b := Dot[lib.Item]{
		x: 2
	}
	println(lib.f(a, b).x)
}
