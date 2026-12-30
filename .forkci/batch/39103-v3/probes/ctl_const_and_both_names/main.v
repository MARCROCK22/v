@[generated]
module main

import shapes

struct width {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	println(Box[int]{5}.v)
	b := shapes.boxes()
	println('${b.len} ${b[0].row.len}')
}
