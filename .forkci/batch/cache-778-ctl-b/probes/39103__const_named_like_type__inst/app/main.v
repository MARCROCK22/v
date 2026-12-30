@[generated]
module main

import shapes

struct width {
	n int
}

struct Crate[T] {
	v T
}

fn main() {
	println(Crate[width]{width{5}}.v.n)
	b := shapes.boxes()
	println('${b.len} ${b[0].row.len}')
}
