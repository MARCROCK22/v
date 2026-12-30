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



struct Mine {
	box Box
}

__global one = Box{}
__global two Box
__global three = &Box{}
__global four = Mine{}

fn main() {
	println(one.s())
	println(two.s())
	println(three.s())
	println(four.box.s())
}
