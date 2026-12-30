module main

const size = 3

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub mut:
	k int
	a [2]int = [2]int{init: size}
	b []int  = [1, 2].map(it + size)
	c int    = twice(size)
	d int    = size
}

pub fn (b Box) s() string {
	return '${b.k} ${b.a} ${b.b} ${b.c} ${b.d}'
}

pub struct Outer {
pub:
	n int
	box Box
}

pub struct Outer2 {
pub:
	outer Outer
	box Box = Box{
		k: 5
	}
}


struct Mine {
	box Box
	o Outer2
}

fn main() {
	println(Outer{}.box.s())
	println(Outer{n: 1}.box.s())
	println(Outer2{}.outer.box.s())
	println(Outer2{}.box.s())
	println(Mine{}.box.s())
	println(Mine{}.o.outer.box.s())
}
