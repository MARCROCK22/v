module main

import user
import maps.zone

struct Row {
	cells [zone.limit]u8
	long  [zone.limit + 1]u8
}
const size = zone.limit * 2

pub fn text() string {
	row := Row{}
	s := "${row.cells.len} ${row.long.len} ${sizeof(Row)}" + " " + [size]u8{}.len.str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
