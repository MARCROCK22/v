module main

import cfg
import shape

struct Box {
	size int
}

fn f(shape Box) string {
	$if shape.size == 5 && cfg.size == 5 {
		return 'then'
	} $else {
		return 'else'
	}
}

fn main() {
	println(f(Box{ size: 1 }))
	println(shape.size)
}
