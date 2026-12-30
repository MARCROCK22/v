module main

$if on {
	import os
} $else {
	import time
}

fn main() {
	println(os.args.len > 0)
}
