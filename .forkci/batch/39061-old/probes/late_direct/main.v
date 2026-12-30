module main

import third
import first

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(third.report()))
	println(first.label())
}
