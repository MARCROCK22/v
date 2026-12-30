module main

import cfg

$if cfg.on {
	#flag -DFOO=3
} $else {
	#flag -DFOO=4
}

fn main() {
	println(int(C.FOO))
}
