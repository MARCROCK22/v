module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	m Mode = Mode.on
	n int = int(Mode.on)
}

pub struct Outer {
pub:
	b Box
}
