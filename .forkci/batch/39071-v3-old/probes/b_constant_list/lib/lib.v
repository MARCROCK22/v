module lib

pub enum Mode {
	off
	on = 4
}

pub const n = [int(Mode.on), int(Mode.off)]
pub const m = [Mode.on]
