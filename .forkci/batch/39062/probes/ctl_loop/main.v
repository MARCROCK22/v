module main

import user
import maps.zone


pub fn text() string {
	row := [zone.limit]int{init: index}
	mut sum := 0
	for i in 0 .. zone.limit {
		sum += row[i]
	}
	for item in row {
		sum += item
	}
	s := sum.str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
