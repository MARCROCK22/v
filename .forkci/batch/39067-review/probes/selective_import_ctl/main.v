module main

import boxes { Box }

fn make[T](x T) string {
	b := Box{
		v: x
	}
	return b.with(x).name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
