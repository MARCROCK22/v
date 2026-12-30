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


interface Named {
	n     int
	shape Shape
}

fn plain() Item {
	return Item{}
}

fn res() !Item {
	return Item{}
}

fn opt() ?Item {
	return Item{}
}

fn zero[T]() T {
	return T{}
}

fn zeroed[T]() T {
	return $zero(T)
}

fn main() {
	println(plain().shape.name())
	println(res() or { panic(err) }.shape.name())
	println(opt() or { panic("none") }.shape.name())
	println(zero[Item]().shape.name())
	println(zeroed[Item]().shape.name())
	d := Named(Item{})
	println(d.shape is Circle)
}
