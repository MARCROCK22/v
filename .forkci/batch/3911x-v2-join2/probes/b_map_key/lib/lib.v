module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n map[Mode]int = {
		Mode.on: 7
	}
}
