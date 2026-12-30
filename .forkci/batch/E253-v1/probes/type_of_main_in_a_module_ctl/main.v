@[generated]
module main

import shapes

struct Item {
	n int
}

struct Thing {
	s string
}

fn main() {
	shapes.show(Item{1})
	shapes.show(Thing{'a'})
	shapes.show(shapes.make())
}
