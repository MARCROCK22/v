pub struct Circle {
pub:
	radius int = 7
}

pub struct Square {}

pub type Shape = Circle | Square

pub fn (s Shape) name() string {
	return match s {
		Circle { 'circle ${s.radius}' }
		Square { 'square' }
	}
}

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}

@[params]
pub struct Cfg {
pub:
	n     int
	shape Shape = Shape{}
}

pub fn draw(c Cfg) string {
	return "${c.n} ${c.shape.name()}"
}

@[params]
struct MineCfg {
	k int
	s Item
}

fn mine(c MineCfg) string {
	return "${c.k} ${c.s.shape.name()}"
}

fn main() {
	println(draw())
	println(draw(n: 2))
	println(draw(shape: Square{}))
	println(draw(Cfg{}))
	println(mine())
	println(mine(k: 3))
}
