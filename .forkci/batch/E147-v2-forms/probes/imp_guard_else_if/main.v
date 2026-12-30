module main

import cfg

$if cfg.level == 4 {
	fn name() string {
		return 'four'
	}
} $else $if cfg.doubled == 10 {
	fn name() string {
		return 'ten'
	}
} $else {
	fn name() string {
		return 'else'
	}
}

fn main() {
	println(name())
}
