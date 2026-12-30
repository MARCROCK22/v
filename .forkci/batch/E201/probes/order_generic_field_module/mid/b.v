module mid

import value { Box, Item }

struct S {
	b Box[int]
}

pub fn show() string {
	return '${S{}.b.id}'
}
