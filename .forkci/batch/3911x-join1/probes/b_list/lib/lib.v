module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n []Mode = [Mode.on, Mode.off]
}
