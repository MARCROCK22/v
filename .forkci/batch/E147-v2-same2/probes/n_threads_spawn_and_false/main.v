module main

import cfg

$if threads && cfg.size == 6 {
	const mode = 'then'
} $else {
	const mode = 'else'
}

fn work() int {
	return cfg.size
}

fn main() {
	t := spawn work()
	println(t.wait())
	println(mode)
}
