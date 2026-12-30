module m

import lib

pub struct Box {
pub:
	a int = lib.twice(lib.size)
	b []int = lib.list().map(it + lib.size)
	c int = lib.Circle{}.r + lib.twice(1)
	d int = int(lib.Kind.b) + lib.twice(0)
	e string = "${lib.size} ${lib.list()}"
	f lib.Circle = lib.Circle{r: lib.twice(2)}
}

pub fn (b Box) s() string {
	return "${b.a} ${b.b} ${b.c} ${b.d} ${b.e} ${b.f.r}"
}
