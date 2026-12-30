module main

import shapes

fn show[T](x T) {
	$if T is shapes.thing {
		println('it')
	} $else {
		println('not it')
	}
}

fn main() {
	shapes.show(shapes.make())
	shapes.show(1)
	shapes.plain(shapes.make())
	show(shapes.make())
	show(1)
}
