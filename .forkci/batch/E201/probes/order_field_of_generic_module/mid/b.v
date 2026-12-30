module mid

import value { Box, Item }

struct G[T] {
	i Item
	t T
}

pub fn show() string {
	return '${G[int]{}.i.id}'
}
