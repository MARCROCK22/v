module lib

import value { Level }

pub struct Box[T] {
pub:
	l Level
	v T
}
