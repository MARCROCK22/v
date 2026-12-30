module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n map[string]int = {
		'a': int(Mode.on)
	}
}
