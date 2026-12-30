module lib

pub enum Mode {
	off
	on
}

pub fn first() string {
	return Mode.on.str()
}
