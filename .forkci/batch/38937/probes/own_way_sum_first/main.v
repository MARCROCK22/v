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

pub type Any = Box | int

pub struct HasAny {
pub:
	a Any
}


type Own = Box | string

fn main() {
	a := HasAny{}.a
	if a is Box {
		println(a.s())
	}
	b := Any{}
	if b is Box {
		println(b.s())
	}
	c := Own{}
	if c is Box {
		println(c.s())
	}
}
