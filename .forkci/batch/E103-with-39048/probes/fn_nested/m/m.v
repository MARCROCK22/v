module m

fn first() int {
	return 3
}

pub struct Inner {
pub:
	n int = first()
}

@[params]
pub struct Cfg {
pub:
	n Inner = Inner{}
}

pub fn draw(c Cfg) Inner {
	return c.n
}

pub struct Pen {}

pub fn (p Pen) draw(c Cfg) Inner {
	return c.n
}
