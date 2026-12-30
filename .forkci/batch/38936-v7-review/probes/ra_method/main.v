module main

import cfg

struct S {}

$if cfg.level == 4 {
	fn (s S) str() string {
		return 'wrong'
	}
}

fn main() {
	println(S{})
}
