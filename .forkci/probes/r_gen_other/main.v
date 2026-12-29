module main

import wrong as cache
import other
import re

struct L {
	clear fn (int) int = unsafe { nil }
	n     int
}

struct E {
	other.D
	z int
}

fn main() {
	println(re.total())
	println(cache.clear('text'))
	println(cache.limit)
	println(other.gen('x'))
	println(other.each(L{}))
	println(other.D{})
	println(E{}.n)
	println(other.c)
	println(other.Box[int]{}.get())
	d := other.D{
		m: 3
	}
	println(d.n)
}
