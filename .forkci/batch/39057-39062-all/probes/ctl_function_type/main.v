module main

import user
import maps.zone

type Take = fn (cells [zone.limit]u8) int

fn take(cells [zone.limit]u8) int {
	return cells.len
}

pub fn text() string {
	run := Take(take)
	s := run([zone.limit]u8{}).str()
	return s
}

fn main() {
	println(text())
	println(user.text())
}
