@[generated]
module main

import shapes

struct thing {
	text string
}

struct Pack[T] {
	v T
}

fn main() {
	println(shapes.Box[shapes.thing]{shapes.thing{5}}.v.n)
	println(shapes.Box[thing]{thing{'own'}}.v.text)
	println(Pack[shapes.thing]{shapes.thing{6}}.v.n)
	println(Pack[thing]{thing{'mine'}}.v.text)
}
