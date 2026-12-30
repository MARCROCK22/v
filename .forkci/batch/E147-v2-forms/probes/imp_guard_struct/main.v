module main

import cfg

$if cfg.doubled == 11 {
	struct Shape {
		wrong int = 1
	}
} $else {
	struct Shape {
		size int = 2
	}
}

fn main() {
	println(Shape{}.size)
}
