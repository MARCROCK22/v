@[generated]
module main

import shapes

struct item {
	n int
}

struct thing {
	s string
}

fn main() {
	shapes.show(item{1})
	shapes.show(thing{'a'})
	shapes.show(shapes.make())
}
