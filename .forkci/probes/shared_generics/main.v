module main

import generics

struct Inner {
mut:
	n int
}

struct Holder implements generics.Counter {
	inner shared Inner
}

fn (h Holder) count() int {
	return rlock h.inner {
		h.inner.n
	}
}

fn main() {
	h := Holder{}
	lock h.inner {
		h.inner.n = 4
	}
	println(generics.Counter(h).count())
}
