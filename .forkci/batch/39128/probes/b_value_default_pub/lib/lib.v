module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub struct Box {
pub:
	cb fn () int = Mode.num
}
