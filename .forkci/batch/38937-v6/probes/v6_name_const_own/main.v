module main

pub type Shape = Circle | int

pub struct Circle {
pub:
	r int = 7
}

pub interface Animal {
	r int
}

pub const shape = Shape(Circle{})

pub struct Box {
pub:
	k int
	v string = shape.type_name()
}

fn main() {
	println(Box{}.v.all_after_last('.'))
}
