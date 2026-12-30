module main

import user
import maps.zone


pub fn text() string {
	row := [zone.limit]int{init: index}
	run := fn [row] () int {
		return row.len + row[1]
	}
	s := run().str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
