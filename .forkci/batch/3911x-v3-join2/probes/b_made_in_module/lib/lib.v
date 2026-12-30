module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n int = int(Mode.on)
}

pub fn new() Box {
	return Box{}
}
