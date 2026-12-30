module boxes

import sizes

pub struct Box {
pub:
	s string = sizes.name
	a []string = sizes.words.clone()
}
