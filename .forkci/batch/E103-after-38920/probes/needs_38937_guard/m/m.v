module m

fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

@[params]
pub struct Cfg {
pub:
	n int = if x := find(3) { x } else { 0 }
}

pub fn draw(c Cfg) int {
	return c.n
}

pub struct Pen {}

pub fn (p Pen) draw(c Cfg) int {
	return c.n
}
