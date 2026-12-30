module main

import shape

struct Data {
	a int
	x string
	c bool
}

fn main() {
	$for field in Data.fields {
		$if field.typ is int && shape.size == 5 {
			println('int ${field.name}')
		} $else $if field.name == shape.name {
			println('named ${field.name}')
		} $else $if shape.on {
			println('other ${field.name}')
		}
		$if shape.size == 5 {
			println('plain ${field.name}')
		}
	}
}
