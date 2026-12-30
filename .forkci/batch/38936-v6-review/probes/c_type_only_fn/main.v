module main

import cfg

$if cfg.Num is int {
	fn a() string {
		return 'then'
	}
} $else {
	fn a() string {
		return 'else'
	}
}

fn main() {
	println(a())
}
