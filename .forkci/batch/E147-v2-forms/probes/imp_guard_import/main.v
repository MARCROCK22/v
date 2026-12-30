module main

import cfg

$if cfg.level == 5 {
	import strings
}

fn main() {
	println(strings.repeat(`a`, 3))
}
