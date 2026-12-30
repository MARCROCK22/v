module main

import shapes

fn named[T](p T) []shapes.Vec[T] {
	half := p / 2
	list := [p, half]
	return [shapes.vec(1.0, half), shapes.vec(list[1], 2.5), shapes.vec(3.0, -p)]
}

fn main() {
	println(named(f32(4.0)).map('${it.x}/${it.y}'))
	println(named(f64(4.0)).map('${it.x}/${it.y}'))
}
