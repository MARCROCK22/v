module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	l []int = [int(Mode.on)]
}
