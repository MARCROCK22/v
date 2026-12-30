module m

import lib { Circle, Kind, list, twice }
import lib as z

pub struct Box {
pub:
	a int = twice(z.size)
	b []int = list().map(it + z.size)
	c int = Circle{}.r + twice(1)
	d int = int(Kind.b) + twice(0)
	e string = "${z.size} ${list()}"
	f Circle = Circle{r: twice(2)}
}

pub fn (b Box) s() string {
	return "${b.a} ${b.b} ${b.c} ${b.d} ${b.e} ${b.f.r}"
}
