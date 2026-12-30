import lib

struct Item {
	k int
}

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
	a := Dot[Item]{
		x: 1
	}
	b := Dot[Item]{
		x: 2
	}
	println(lib.f(a, b).x)
}
