module main

import shapes

struct Item {
	n int
}

struct Holder {
	item Item
}

fn main() {
	shapes.show(Holder{
		item: Item{5}
	})
	shapes.show(shapes.Holder{
		item: shapes.Item{'text'}
	})
}
