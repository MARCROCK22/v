module main

import user
import maps.zone

const bits = 1 << zone.limit

pub fn text() string {
	s := "${bits} ${1 << zone.limit}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
