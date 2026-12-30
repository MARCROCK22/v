module m

const size = 3

@[params]
pub struct Cfg {
pub:
	n int = size
}

pub fn draw(c Cfg) int {
	return c.n
}

pub struct Pen {}

pub fn (p Pen) draw(c Cfg) int {
	return c.n
}
