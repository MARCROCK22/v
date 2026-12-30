module main

import user
import zone


pub fn text() string {
	s := match 6 {
		0...zone.limit { "in" }
		else { "out" }
	}
	return s
}

fn main() {
	println(text())
	println(user.text())
}
