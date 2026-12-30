module m

fn first() int {
	return 3
}

pub enum Kind {
	a
	b = 5
}

@[params]
pub struct Cfg {
pub:
	n int = int(Kind.b) + first()
}

pub fn draw(c Cfg) int {
	return c.n
}

pub struct Pen {}

pub fn (p Pen) draw(c Cfg) int {
	return c.n
}
