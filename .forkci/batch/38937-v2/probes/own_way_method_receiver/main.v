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

pub fn (mut b Box) inc() int {
	b.k++
	return b.k
}




fn main() {
	println(Box{}.c)
	mut b := Box{}
	println(b.inc())
	println(b.s())
	println(Box{} == Box{})
	x := [Box{}].map(it.s())
	println(x)
}
