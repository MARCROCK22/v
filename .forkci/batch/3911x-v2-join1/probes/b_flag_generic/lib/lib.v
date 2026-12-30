module lib

@[flag]
pub enum Mode {
	off
	on
	slow
}

pub struct Box[T] {
pub:
	n Mode = Mode.on | Mode.slow
	v T
}
