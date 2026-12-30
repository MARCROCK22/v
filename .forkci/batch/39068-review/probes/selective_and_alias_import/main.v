module main

import shapes as s
import shapes { vec }

fn named[T]() []s.Vec[T] {
	return [s.vec(1.0, 2.5), vec(3.0, 4.5)]
}

fn main() {
	for v in named[f32]() {
		println(v.y)
	}
	for v in named[f64]() {
		println(v.y)
	}
}
