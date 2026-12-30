module main

import m
import m2

fn generic() string {
	return 'main'
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(generic())
	println(m.generic())
	println(m.through(2))
	println(m2.generic(5))
	println(m2.generic('x'))
	println(id('i'))
}
