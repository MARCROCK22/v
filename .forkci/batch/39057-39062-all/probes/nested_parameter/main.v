module main

import user
import maps.zone

fn size(cells [zone.limit]int) int {
	return cells.len
}

pub fn text() string {
	s := size([zone.limit]int{}).str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
