module main

import lib.app.zone

fn main() {
	mut arr := [zone.limit]int{}
	arr[6] = 1
	println('${arr.len} ${zone.total()}')
}
