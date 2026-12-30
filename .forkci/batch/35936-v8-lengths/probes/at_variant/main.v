module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

type Row = [zone.limit]u8
type Any = Row | int

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	value := Any(Row(b.data))
	if value is Row {
		println('${value.len} ${value[6]}')
	}
	println(zone.total())
}
