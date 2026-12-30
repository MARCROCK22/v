@[generated]
module main

import colors
import shapes

struct generic {
	n string
}

fn make(n string) generic {
	return generic{n}
}

fn id[T](v T) T {
	return v
}

fn both[A, B](a A, b B) (B, A) {
	return b, a
}

fn main() {
	println(id(make('a')).n)
	println(id(colors.make(2)).c)
	println(id(shapes.make(3)).s)
	println(colors.id(make('b')).n)
	println(colors.id(shapes.make(4)).s)
	println(colors.twice(5))
	x, y := both(shapes.make(6), colors.make(7))
	println(x.c)
	println(y.s)
}
