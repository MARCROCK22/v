module main

import user
import maps.zone


pub fn text() string {
	deep := [zone.limit][zone.twice]u8{}
	s := "${deep.len} ${deep[0].len}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
