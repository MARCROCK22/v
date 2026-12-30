module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	l []int = [3, 1].sorted()
	m Mode = Mode.on
	n int = int(Mode.on)
}
