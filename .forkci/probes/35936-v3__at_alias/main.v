module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

type Row = [zone.limit]u8

struct Held {
	row Row
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	held := Held{
		row: b.data
	}
	println('${held.row.len} ${held.row[6]} ${sizeof(Row)}')
	println(zone.total())
}
