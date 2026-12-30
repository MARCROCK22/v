module lib

@[flag]
pub enum Mode {
	off
	on
	slow
}

pub struct Box {
pub:
	n Mode = Mode.on | Mode.slow
}
