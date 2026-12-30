module boxes

import sizes as s

pub struct Box[T] {
pub:
	v T
	n int = s.size
	w []string = s.words
}
