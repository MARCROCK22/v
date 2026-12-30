module mid

import value { Box, Item }

struct Cell[T] {
	v T
}

pub fn show() string {
	return '${Cell[Item]{}.v.id}'
}
