module main

import user
import maps.zone

enum Level {
	low  = zone.limit
	next
}

pub fn text() string {
	s := "${int(Level.low)} ${int(Level.next)}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
