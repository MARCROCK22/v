module main

import user
import maps.zone

type Row = [zone.limit]u8

pub fn text() string {
	row := Row([zone.limit]u8{})
	s := "${row.len} ${sizeof(Row)}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
