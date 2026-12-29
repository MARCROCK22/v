module main

import cache
import re

struct Inner {
	n int = cache.clear('text')
	m int = cache.clone()
}

struct Outer {
	Inner
	k int = cache.clear('ab')
}

struct Deep {
	Outer
}

fn main() {
	a := Outer{}
	println('${a.n} ${a.m} ${a.k}')
	b := Outer{
		k: 9
	}
	println('${b.n} ${b.m} ${b.k}')
	c := Deep{
		n: 1
	}
	println('${c.n} ${c.m} ${c.k}')
	println(re.f())
}
