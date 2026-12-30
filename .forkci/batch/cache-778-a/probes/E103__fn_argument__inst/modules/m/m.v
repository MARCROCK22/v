module m

fn first() int {
	return 3
}

fn add(a int, b int) int {
	return a + b
}

@[params]
pub struct Cfg {
pub:
	n int = add(first(), 1)
}

pub fn draw(c Cfg) int {
	return c.n
}

pub struct Pen {}

pub fn (p Pen) draw(c Cfg) int {
	return c.n
}
