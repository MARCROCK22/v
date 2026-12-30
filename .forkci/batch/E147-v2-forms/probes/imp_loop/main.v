module main

import cfg

struct Shape {
	size int
	name string
}

fn main() {
	$for field in Shape.fields {
		$if field.typ is int && cfg.level == 5 {
			println(field.name)
		}
	}
}
