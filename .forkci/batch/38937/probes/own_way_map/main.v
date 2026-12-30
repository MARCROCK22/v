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
	x := map[string]Box{}
	println(x['z'].s())
	y := {'a': Box{}}
	println(y['a'].s())
	println(y['b'].s())
	mut z := map[string]Box{}
	z['q'].k = 4
	println(z['q'].s())
	w := x['z'] or { Box{k: 9} }
	println(w.s())
}
