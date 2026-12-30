module lib

pub enum Mode {
	off
	on = 4
}

pub type Any = Mode | int

pub struct Box {
pub:
	n Any = Mode.on
}
