module lib

import value { Mode }

pub fn b() int {
	return int(Mode.on)
}

pub fn c() Mode {
	return Mode.on
}

pub struct Box {
pub:
	m Mode = Mode.on
	n int  = int(Mode.on)
}
