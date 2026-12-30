module main

import lib.app.zone

fn sum(data [zone.limit]int) int {
	return data.len
}

fn main() {
	println('${sum([zone.limit]int{})} ${zone.total()}')
}
