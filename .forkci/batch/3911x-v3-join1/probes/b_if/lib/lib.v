module lib

pub enum Mode {
	off
	on = 4
}

const big = 3

pub struct Box {
pub:
	n int = if big > 1 { int(Mode.on) } else { 0 }
}
