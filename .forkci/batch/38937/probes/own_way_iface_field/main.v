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

pub interface S {
	s() string
}

pub struct HasS {
pub:
	a S = Box{}
	b S = &Box{
		k: 1
	}
}




fn main() {
	h := HasS{}
	println(h.a.s())
	println(h.b.s())
	x := S(Box{})
	println(x.s())
}
