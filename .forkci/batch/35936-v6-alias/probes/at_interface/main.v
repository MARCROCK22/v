module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

interface Sized {
	size(row [zone.limit]u8) int
}

fn (b Buffer) size(row [zone.limit]u8) int {
	return b.data[6] + row.len
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	value := Sized(b)
	println(value.size(b.data))
	println(zone.total())
}
