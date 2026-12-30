module main

import cfg

$if cfg.level == 5 {
	fn a() int {
		return 1
	}
} $else {
	fn a() int {
		return 2
	}
}

fn main() {
	println(a())
}
