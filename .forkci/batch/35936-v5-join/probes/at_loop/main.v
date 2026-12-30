module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	mut sum := 0
	for i, x in b.data {
		sum += i + x
	}
	println(sum)
	println(zone.total())
}
