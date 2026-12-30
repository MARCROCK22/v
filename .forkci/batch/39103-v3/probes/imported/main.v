module main

import shapes

struct Local[T] {
	v T
}

fn local[T](v T) Local[T] {
	return Local[T]{v}
}

fn main() {
	println(shapes.make(5).v.n)
	println(shapes.make(6).get().n)
	println(shapes.list(7)[0].v.n)
	println(local(shapes.make(8)).v.v.n)
	println(local(shapes.make(9).v).v.n)
}
