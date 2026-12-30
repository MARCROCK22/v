module lib

import value { Mode }

pub struct Box {
pub:
	m Mode = Mode.on
	n int = int(Mode.on)
}
