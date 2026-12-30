module lib

pub enum Mode {
	off
	on = 4
}

const big = 3

pub struct Box {
pub:
	m Mode = if big > 1 { Mode.on } else { .off }
}
