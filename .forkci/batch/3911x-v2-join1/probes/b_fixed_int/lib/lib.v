module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n [2]int = [int(Mode.on), int(Mode.off)]!
}
