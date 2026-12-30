module user

import draw.room

fn bytes[T]() int {
	return int(sizeof(T))
}

fn same[T](value T) T {
	return value
}

pub fn text() string {
	s := "${bytes[[room.limit]u8]()} ${same([room.limit]u8{}).len} ${bytes[[room.limit + 2]u8]()}"
	return s
}
