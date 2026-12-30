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
	a [2]int = [2]int{init: size}
	b []int = [1].map(it + size)
	s string = Kind.b.str()
}



fn main() {
	b := Box{a: [7, 8]!, b: [5]}
	println("${b.a} ${b.b} ${b.s}")
	c := Box{...b, s: "x"}
	println("${c.a} ${c.b} ${c.s}")
	d := Box{...b, a: [1, 1]!}
	println("${d.a} ${d.b} ${d.s}")
}
