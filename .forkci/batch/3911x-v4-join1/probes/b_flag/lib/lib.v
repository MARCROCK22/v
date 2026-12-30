module lib

@[flag]
pub enum Mode {
	off
	on
	slow
}

pub struct Box {
pub:
	n int = int(Mode.on | Mode.slow)
}
