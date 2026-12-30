module lib

pub enum Mode {
	off
	on = 4
}

pub fn a() int {
	return int(Mode.on)
}
