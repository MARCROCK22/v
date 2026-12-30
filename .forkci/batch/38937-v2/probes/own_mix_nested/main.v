module main

pub enum Kind {
	a
	b
}

const size = 3

pub struct Inner {
pub:
	a [2]int = [2]int{init: size}
}

pub struct Box {
pub:
	inner Inner
	s string = Kind.b.str()
}



fn main() {
	b := Box{}
	println("${b.inner.a} ${b.s}")
}
