module main

import shapes

fn listed[T]() []shapes.Vec[T] {
	return [shapes.Vec.same(2.5)]
}

fn main() {
	println(listed[f32]()[0].y)
}
