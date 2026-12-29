module main

import m
import generic

fn id[T](x T) T {
	return x
}

fn main() {
	println(m.generic())
	println(generic.generic())
	println(generic.other())
	println(id(1))
}
