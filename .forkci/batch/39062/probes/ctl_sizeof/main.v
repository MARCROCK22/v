module main

import user
import maps.zone


pub fn text() string {
	s := "${sizeof([zone.limit]u16)} ${sizeof([zone.limit * 2]u8)}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
