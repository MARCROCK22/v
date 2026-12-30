module main

import shapes

struct Holder[T] {
	x T
}

fn (h Holder[T]) vec(y f64) T {
	return h.x
}

fn typed[T](x T, y f64) []shapes.Vec[f64] {
	println(shapes.half(x))
	return [shapes.vec(y, 2.5), shapes.vec(1.0, y)]
}

fn half_of_five[T]() T {
	return shapes.half(5.0)
}

fn explicit[T]() []shapes.Vec[T] {
	return [shapes.vec[T](1.0, 2.5)]
}

fn text[T](x T) shapes.Vec[string] {
	h := Holder[T]{x}
	println(h.vec(1.5))
	return shapes.vec('a', 'b')
}

fn main() {
	println(typed(f32(3), 1.5)[1].y)
	println(half_of_five[f32]())
	println(half_of_five[f64]())
	println(explicit[f32]()[0].y)
	println(text(9).y)
	println(shapes.vec(1, 2).y)
}
