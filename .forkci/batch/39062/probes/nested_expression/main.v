module main

import user
import maps.zone


pub fn text() string {
	s := [zone.limit * 2 + 1]u8{}.len.str() + " " + [1 + zone.limit]u8{}.len.str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
