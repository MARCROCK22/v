module main

import os
import maps.zone
import middle

fn main() {
	size := $d("size", 1)
	println("${os.args[1..]} ${os.get_line()} ${zone.limit} ${size}")
	middle.run()
	exit(3)
}
