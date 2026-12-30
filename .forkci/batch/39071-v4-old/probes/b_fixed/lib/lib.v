module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n [2]Mode = [Mode.on, Mode.off]!
}
