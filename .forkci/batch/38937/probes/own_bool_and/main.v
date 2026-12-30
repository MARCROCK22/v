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

const nums = [8, 9]
const name = 'b'
const shape = Shape(Circle{})

pub struct Box {
pub:
	k int
	v bool = nums.len == 2 && !(name == "")
}



fn main() {
	println(Box{}.v)
}
