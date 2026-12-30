module boxes

import sizes

pub struct Box[T] {
pub:
	v T
	n int = sizes.size
	w []string = sizes.words
}
