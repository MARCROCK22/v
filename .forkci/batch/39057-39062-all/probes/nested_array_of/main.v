module main

import user
import maps.zone


pub fn text() string {
	list := [][zone.limit]u8{len: 2}
	deep := [2][zone.limit]u8{}
	s := "${list[1].len} ${deep[1].len} ${sizeof(deep)}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
