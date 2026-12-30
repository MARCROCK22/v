module boxes

import sizes
import widths

const size = 300

pub struct Box {
pub:
	n int = sizes.size
	m int = widths.size
	s string = widths.name + sizes.name
	o int = size
}
