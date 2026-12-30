module main

import lib.hash

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(hash.next()))
}
