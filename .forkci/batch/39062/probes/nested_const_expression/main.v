module main

import user
import maps.zone

const size = zone.limit * 2
const more = size + zone.limit

pub fn text() string {
	s := [size]u8{}.len.str() + " " + [more]u8{}.len.str() + " " + more.str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
