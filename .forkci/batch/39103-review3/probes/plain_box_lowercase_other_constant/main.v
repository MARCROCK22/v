@[generated]
module main

import shapes

const size = 3

struct Box {
	n int
}

struct Row {
	boxes [size]Box
}

fn main() {
	mut boxes := [size]Box{}
	boxes[1] = Box{4}
	println(Row{boxes}.boxes[1].n)
	println(shapes.pack(5).v.n)
}
