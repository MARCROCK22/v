module main

import user
import zone


pub fn text() string {
	s := [zone.limit]int{}.len.str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
