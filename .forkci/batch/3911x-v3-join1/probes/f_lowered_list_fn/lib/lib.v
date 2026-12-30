module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	f fn () int = fn () int {
		return 1
	}
	m Mode = Mode.on
	n int = int(Mode.on)
}
