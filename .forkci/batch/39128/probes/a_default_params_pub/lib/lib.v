module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

@[params]
pub struct Cfg {
pub:
	n int = Mode.num()
}

pub fn draw(c Cfg) int {
	return c.n
}
