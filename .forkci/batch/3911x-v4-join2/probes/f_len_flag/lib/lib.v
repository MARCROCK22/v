module lib

@[flag]
pub enum Mode {
	off
	on
}

pub struct Box {
pub:
	m Mode = Mode.on
}
