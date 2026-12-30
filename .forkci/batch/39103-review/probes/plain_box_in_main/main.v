@[generated]
module main

import shapes

const width = 3

struct Box {
	n int
}

struct Row {
	boxes [width]Box
}

fn id[T](v T) T {
	return v
}

fn main() {
	mut boxes := [width]Box{}
	boxes[1] = Box{4}
	println(boxes.len)
	println(id(boxes)[1].n)
	println(Row{boxes}.boxes[1].n)
	println(shapes.pack(5).v.n)
}
