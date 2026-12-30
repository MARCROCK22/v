module main

import cfg

$if cfg.on {
	import os
} $else {
	import time
}

fn main() {
	println(os.args.len > 0)
}
