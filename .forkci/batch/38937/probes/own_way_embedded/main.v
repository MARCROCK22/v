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

pub struct Emb {
	Box
pub:
	n int
}

pub struct Emb2 {
	Emb
pub:
	o int
}

pub struct Emb3 {
	Box = Box{
		k: 6
	}
pub:
	n int
}


struct Mine {
	Box
	q int
}

fn main() {
	println(Emb{}.s())
	println(Emb{k: 1}.s())
	println(Emb{n: 1}.s())
	println(Emb2{}.s())
	println(Emb2{k: 2}.s())
	println(Emb3{}.s())
	println(Emb3{n: 2}.s())
	println(Emb3{d: 3}.s())
	println(Mine{}.s())
	println(Mine{k: 3}.s())
	println(Mine{q: 3}.s())
}
