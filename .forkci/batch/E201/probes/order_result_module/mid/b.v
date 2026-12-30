module mid

import value { Box, Item }

fn r() Item {
	return Item{}
}

pub fn show() string {
	return '${r().id}'
}
