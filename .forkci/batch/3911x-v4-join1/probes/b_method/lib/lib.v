module lib

pub enum Mode {
	off
	on = 4
}

pub fn (m Mode) num() int {
	return int(m)
}

pub struct Box {
pub:
	n int = Mode.on.num()
}
