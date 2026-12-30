module main

import value { Box }

fn pick[T](v T) T {
	b := Box[T]{
		v: v
	}
	return b.v
}

fn second() int {
	return pick[int](4)
}
