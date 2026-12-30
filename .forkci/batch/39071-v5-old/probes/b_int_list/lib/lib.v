module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n []int = [int(Mode.on), int(Mode.off)]
}
