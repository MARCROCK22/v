module lib

import value { Mode }

pub struct Box[T] {
pub:
	m Mode
	v T
}
