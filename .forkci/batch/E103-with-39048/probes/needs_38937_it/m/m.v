module m

@[params]
pub struct Cfg {
pub:
	n int = [2].map(it + 1)[0]
}

pub fn draw(c Cfg) int {
	return c.n
}

pub struct Pen {}

pub fn (p Pen) draw(c Cfg) int {
	return c.n
}
