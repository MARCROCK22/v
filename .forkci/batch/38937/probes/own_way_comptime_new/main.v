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



fn new_of[T]() &T {
	return &T{}
}

fn main() {
	x := new_of[Box]()
	println(x.s())
	$for f in Box.fields {
		print(f.name + " ")
	}
	println("")
}
