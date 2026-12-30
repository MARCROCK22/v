module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	m Mode = Mode.on
}

pub const box = Box{}
