module main

import shapes

fn id[T](x T) T {
	return x
}

fn main() {
	println(shapes.make(1).n)
	println(shapes.run())
	println(id(shapes.make(3)).n)
	println(id([shapes.make(3)]).len)
}
