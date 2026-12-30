module main

import user
import maps.zone


pub fn text() string {
	s := [int(zone.wide)]u8{}.len.str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
