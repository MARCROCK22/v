module main

import cfg

$if cfg.minus == 3 {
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
