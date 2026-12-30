module lib

import value

pub type Mode = value.Mode

pub struct Box {
pub:
	n int  = int(Mode.on)
	m Mode = Mode.on
}
