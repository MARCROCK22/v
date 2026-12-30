module main

import user
import maps.zone

struct Grid {
	cells [int(zone.Size.big)]u8
}

pub fn text() string {
	row := [int(zone.Size.next)]u8{}
	s := "${row.len} ${sizeof(Grid)}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
