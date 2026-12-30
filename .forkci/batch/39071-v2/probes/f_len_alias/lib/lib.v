module lib

pub enum Mode {
	off
	on = 4
}

pub type Way = Mode

pub struct Box {
pub:
	m Mode = Way.on
}
