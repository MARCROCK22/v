module lib

pub enum Mode {
	off
	on = 4
}

fn num(m Mode) int {
	return int(m)
}

pub struct Box {
pub:
	n int = num(Mode.on)
}
