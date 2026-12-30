module sub

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n int = int(Mode.on)
}

pub fn f() int {
	return int(Mode.on)
}
