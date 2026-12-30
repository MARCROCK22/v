module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

struct Shape {
	size int
	name string
}

fn main() {
	$for field in Shape.fields {
		$if field.typ is int && level == 5 {
			println(field.name)
		}
	}
}
