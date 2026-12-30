module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n int = int(Mode.on)
	f fn () int = fn () int {
		return int(Mode.on)
	}
}
