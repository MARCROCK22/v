module lib

pub enum Mode {
	off
	on = 4
}

const first = Mode.on

pub struct Box {
pub:
	m Mode = first
}
