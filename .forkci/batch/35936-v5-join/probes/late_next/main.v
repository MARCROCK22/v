module main

import first
import second

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(second.report()))
	println(first.label())
}
