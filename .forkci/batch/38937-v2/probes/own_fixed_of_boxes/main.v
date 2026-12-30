module main

pub struct Box {
pub:
	v []int = [1, 2].map(it + 1)
}

pub struct Outer {
pub:
	a [2]Box
	b [2]Box = [2]Box{}
	c Box = Box{}
}



fn main() {
	o := Outer{}
	println("${o.a[1].v} ${o.b[1].v} ${o.c.v}")
}
