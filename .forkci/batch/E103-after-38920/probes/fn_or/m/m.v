module m

fn first() int {
	return 3
}

fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

@[params]
pub struct Cfg {
pub:
	n int = find(0) or { first() }
}

pub fn draw(c Cfg) int {
	return c.n
}

pub struct Pen {}

pub fn (p Pen) draw(c Cfg) int {
	return c.n
}
