module main

import lib.app.zone

const size = zone.limit + 1

fn main() {
	arr := [size]int{}
	println('${arr.len} ${zone.total()}')
}
