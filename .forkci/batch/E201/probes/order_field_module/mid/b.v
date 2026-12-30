module mid

import value { Box, Item }

struct S {
	i Item
}

pub fn show() string {
	return '${S{}.i.id}'
}
