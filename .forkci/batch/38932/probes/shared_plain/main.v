module main

import plain

struct Inner {
mut:
	n int
}

struct Holder implements plain.Counter {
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
	println(plain.Counter(h).count())
}
