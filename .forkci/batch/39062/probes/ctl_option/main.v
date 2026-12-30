module main

import user
import maps.zone

fn maybe(ok bool) ?[zone.limit]u8 {
	if ok {
		return [zone.limit]u8{}
	}
	return none
}

pub fn text() string {
	row := maybe(true) or { [zone.limit]u8{} }
	s := row.len.str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
