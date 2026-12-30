module main

import boxes as bx

fn make[T](x T) string {
	b := bx.Box{
		v: x
	}
	return b.with(x).name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
