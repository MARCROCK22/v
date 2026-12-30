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



fn main() {
	a := []Item{len: 2}
	println(a[1].shape.name())
	b := [2]Item{}
	println(b[1].shape.name())
	c := []Item{len: 2, init: Item{n: index}}
	println(c[1].shape.name())
	mut d := []Item{}
	d << Item{}
	println(d[0].shape.name())
	e := [Item{}, Item{n: 1}]
	println(e[1].shape.name())
}
