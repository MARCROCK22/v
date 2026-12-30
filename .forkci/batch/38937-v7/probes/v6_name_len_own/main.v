module main

pub type Shape = Circle | int

pub struct Circle {
pub:
	r int = 7
}

pub interface Animal {
	r int
}

pub struct Box {
pub:
	k int
	v int = Shape(1).type_name().len
}

fn main() {
	println(Box{}.v)
}
