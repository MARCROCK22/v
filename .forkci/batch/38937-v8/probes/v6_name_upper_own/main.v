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
	v string = Shape(1).type_name().to_upper()
}

fn main() {
	println(Box{}.v)
}
