module main

import low
import high

fn same[T](value T) T {
	return value
}

fn main() {
	a := same(low.Held{})
	b := same(high.Held{})
	println('${a.data.len} ${b.data.len} ${sizeof(a)} ${sizeof(b)} ${low.size()} ${high.size()}')
}
