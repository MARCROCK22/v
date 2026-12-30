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
	a := []Box{len: 2}
	println(a[1].s())
	b := [2]Box{}
	println(b[1].s())
	c := [Box{}, Box{k: 1}]
	println(c[1].s())
	mut d := []Box{}
	d << Box{}
	println(d[0].s())
	e := []Box{len: 2, init: Box{k: index}}
	println(e[1].s())
	f := [2]Box{init: Box{k: index}}
	println(f[1].s())
}
