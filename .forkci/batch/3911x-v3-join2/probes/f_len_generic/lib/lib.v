module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box[T] {
pub:
	v T
	m Mode = Mode.on
	n int = int(Mode.on)
}
