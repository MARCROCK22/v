module m

import dep as d

pub struct Box {
pub:
	k int
	v string = '${d.size} ${[1]}'
}
