module lib

pub enum Mode {
	off
	label
}

pub fn first() string {
	return Mode.label.str()
}
