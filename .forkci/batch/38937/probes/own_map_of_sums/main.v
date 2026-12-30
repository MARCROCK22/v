module main

pub struct Circle {
pub mut:
	r int = 7
}

pub fn (c Circle) area() int {
	return c.r * c.r
}

pub fn (c Circle) + (o Circle) Circle {
	return Circle{
		r: c.r + o.r
	}
}

pub fn Circle.unit() Circle {
	return Circle{
		r: 1
	}
}

pub struct Square {
pub:
	side int = 2
}

pub type Shape = Circle | Square

pub interface HasArea {
	area() int
}

pub struct Box {
pub:
	k int
	v map[string]Shape = {
		'a': Shape(Circle{})
		'b': Square{}
	}
}



fn main() {
	b := Box{}
	x := b.v['b'] or { panic('no') }
	println(x is Square)
}
