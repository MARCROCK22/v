module gen

import draw.lines

pub fn size[T]() int {
	return int(sizeof(T))
}

pub fn size_of[T](value T) int {
	return int(sizeof(T))
}

pub fn name[T]() string {
	return typeof[T]().name
}

pub fn own() int {
	return size[[lines.limit]u8]() + lines.limit
}
