module main

import cfg

$if threads {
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
