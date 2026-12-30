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

@[params]
pub struct Cfg {
pub:
	k int
	b []int = [1, 2].map(it + size)
}

pub fn draw(c Cfg) string {
	return "${c.k} ${c.b}"
}


@[params]
struct Mine {
	q int
	box Box
}

fn mine(c Mine) string {
	return "${c.q} ${c.box.s()}"
}

fn main() {
	println(draw())
	println(draw(k: 1))
	println(draw(Cfg{}))
	println(mine())
	println(mine(q: 1))
}
