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

pub struct O {
pub:
	a ?Box = Box{}
	b ?Box
}


fn f() ?Box {
	return Box{}
}

fn main() {
	o := O{}
	println((o.a or { Box{k: 7} }).s())
	println((o.b or { Box{k: 7} }).s())
	println((f() or { panic("no") }).s())
}
