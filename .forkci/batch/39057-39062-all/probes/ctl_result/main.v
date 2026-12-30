module main

import user
import maps.zone

fn make() [zone.limit]int {
	return [zone.limit]int{init: index}
}

pub fn text() string {
	cells := make()
	s := "${cells.len} ${cells[zone.limit - 1]}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
