module main

const size = 3

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	cb fn () int = fn () int {
		return size
	}
	a [2]int = [2]int{init: size}
	b []int = [1].map(it + size)
	c int = twice(size)
	d int = match size {
		3 { 1 }
		else { 2 }
	}
}



fn main() {
	b := Box{}
	println("${b.cb()} ${b.a} ${b.b} ${b.c} ${b.d}")
	c := Box{cb: fn () int {
		return 9
	}}
	println("${c.cb()} ${c.a} ${c.b} ${c.c} ${c.d}")
}
