module main

import shapes

fn show[T](x T) {
	$if T is $struct {
		println('struct')
	} $else {
		println('other')
	}
}

fn main() {
	show(shapes.make())
	shapes.inside()
}
