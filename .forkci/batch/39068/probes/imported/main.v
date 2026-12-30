module main

import shapes

fn listed[T]() []shapes.Vec[T] {
	return [shapes.vec(1.0, 2.5)]
}

fn main() {
	println(listed[f32]()[0].y)
	u := shapes.unit[f32]()
	println('${u[0].x} ${u[0].y} ${u[1].x} ${u[1].y}')
	println(shapes.unit[f64]()[1].y)
}
