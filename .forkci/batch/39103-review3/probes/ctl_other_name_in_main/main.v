@[generated]
module main

import shapes

const width = 3

struct Crate {
	n int
}

struct Row {
	boxes [width]Crate
}

fn main() {
	mut boxes := [width]Crate{}
	boxes[1] = Crate{4}
	println(Row{boxes}.boxes[1].n)
	println(shapes.pack(5).v.n)
}
