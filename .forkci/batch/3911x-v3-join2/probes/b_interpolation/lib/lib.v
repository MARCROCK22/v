module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n string = 'm=${Mode.on}'
}
