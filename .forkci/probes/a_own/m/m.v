module m

pub const size = 4
pub const items = [1, 2, 3]
pub const conf = Conf{
	n:   7
	sub: Sub{
		x: 9
	}
}

pub struct Sub {
pub:
	x int
}

pub struct Conf {
pub:
	n   int
	sub Sub
}

pub fn (c Conf) total() int {
	return c.n + c.sub.x
}

pub fn Conf.make() Conf {
	return conf
}

pub enum Color {
	red
	green
}

pub type MyInt = int
pub type Num = int | string

pub fn twice(n int) int {
	return n * 2
}

pub fn id[T](x T) T {
	return x
}

pub fn maybe(n int) ?int {
	return if n == 0 { none } else { n }
}

pub fn own() int {
	return (m).size + (m).twice(1)
}
