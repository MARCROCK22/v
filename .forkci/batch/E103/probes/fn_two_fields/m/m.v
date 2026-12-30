module m

fn first() int {
	return 3
}

fn last() int {
	return 4
}

@[params]
pub struct Cfg {
pub:
	a int = first()
	b int = last()
}

pub fn draw(c Cfg) int {
	return c.a * 10 + c.b
}
