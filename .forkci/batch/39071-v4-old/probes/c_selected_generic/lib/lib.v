module lib

import value { Mode }

pub struct Box[T] {
pub:
	m Mode = Mode.on
	n int = int(Mode.on)
	v T
}
