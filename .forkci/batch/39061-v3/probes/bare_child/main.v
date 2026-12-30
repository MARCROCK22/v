module main

import pack
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut s := same(pack.get())
	s.label += "!"
	println("${s.label} ${zone.count()}")
}
