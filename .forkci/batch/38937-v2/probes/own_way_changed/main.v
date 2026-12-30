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





fn main() {
	mut a := Box{}
	mut b := Box{}
	a.b[0] = 9
	a.a[0] = 9
	println(a.s())
	println(b.s())
	b.b << 1
	println(b.b)
	println(Box{}.b)
}
