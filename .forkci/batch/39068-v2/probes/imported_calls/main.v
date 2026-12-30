module main

import shapes

fn direct[T]() shapes.Vec[T] {
	return shapes.vec(1.0, 2.5)
}

fn listed[T](x T) []shapes.Vec[T] {
	return [shapes.vec(1.0, 2.5), shapes.vec(x, 3.0), shapes.vec(4, x), shapes.sum(1.5, 2.5)]
}

fn mapped[T]() map[string]shapes.Vec[T] {
	return {
		'a': shapes.vec(1.0, 2.5)
	}
}

fn main() {
	println(direct[f32]().y)
	println(direct[f64]().y)
	for v in listed(f32(7.5)) {
		println('${v.x} ${v.y}')
	}
	for v in listed(f64(8.5)) {
		println('${v.x} ${v.y}')
	}
	println(mapped[f32]()['a'].y)
}
