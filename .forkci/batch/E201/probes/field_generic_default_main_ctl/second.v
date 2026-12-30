module main

import value { Item }

struct W[T] {
	w T
	b Item
}

fn show() {
	x := W[int]{
		w: 1
	}
	println(x.b.k)
	text := x.b.k + '!'
	println(text)
	println(x.b.k == 'imported')
}
