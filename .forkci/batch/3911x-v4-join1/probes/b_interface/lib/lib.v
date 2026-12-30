module lib

pub enum Mode {
	off
	on = 4
}

pub interface Get {
	get() int
}

pub fn (m Mode) get() int {
	return int(m)
}

pub struct Box {
pub:
	n Get = Mode.on
}
