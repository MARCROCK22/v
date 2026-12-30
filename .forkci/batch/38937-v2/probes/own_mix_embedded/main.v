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
	Inner
pub:
	s string = Kind.b.str()
}



fn main() {
	b := Box{}
	println("${b.a} ${b.s}")
	c := Box{a: [1, 2]!}
	println("${c.a} ${c.s}")
}
