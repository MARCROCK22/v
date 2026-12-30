module m

import lib as z

pub struct Box {
pub:
	a int = z.twice(z.size)
	b []int = z.list().map(it + z.size)
	c int = z.Circle{}.r + z.twice(1)
	d int = int(z.Kind.b) + z.twice(0)
	e string = "${z.size} ${z.list()}"
	f z.Circle = z.Circle{r: z.twice(2)}
}

pub fn (b Box) s() string {
	return "${b.a} ${b.b} ${b.c} ${b.d} ${b.e} ${b.f.r}"
}
