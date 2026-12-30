module main

import shapes

fn main() {
	b := shapes.pack(5)
	println(b.get().n)
	println(shapes.unpack(b).n)
	println(shapes.list(6)[0].v.n)
}
