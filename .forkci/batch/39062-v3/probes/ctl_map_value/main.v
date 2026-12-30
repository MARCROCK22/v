module main

import user
import maps.zone


pub fn text() string {
	mut table := map[string][zone.limit]u8{}
	table["a"] = [zone.limit]u8{}
	s := table["a"].len.str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
