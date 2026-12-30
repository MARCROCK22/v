module main

import user
import maps.zone

fn bytes[T]() int {
	return int(sizeof(T))
}

fn same[T](value T) T {
	return value
}

pub fn text() string {
	s := "${bytes[[zone.limit]u8]()} ${same([zone.limit]u8{}).len} ${bytes[[zone.limit + 2]u8]()}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
