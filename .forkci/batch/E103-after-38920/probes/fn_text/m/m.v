module m

fn first() string {
	return 'three'
}

@[params]
pub struct Cfg {
pub:
	n string = first()
}

pub fn draw(c Cfg) string {
	return c.n
}

pub struct Pen {}

pub fn (p Pen) draw(c Cfg) string {
	return c.n
}
