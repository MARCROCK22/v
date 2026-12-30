module lib

pub enum Mode {
	off
	on = 4
}

pub const n = int(Mode.on)
pub const m = Mode.on
