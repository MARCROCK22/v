module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	n u8 = u8(Mode.on)
}
