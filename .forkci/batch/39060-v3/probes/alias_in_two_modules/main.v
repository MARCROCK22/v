module main

import one
import two

fn first() one.Boxed[int, string] {
	return one.Boxed[int, string]{}
}

fn second() two.Boxed[int, string] {
	return two.Boxed[int, string]{}
}

fn main() {
	a := first()
	b := second()
	println(a.names[bool]())
	println(b.names[bool]())
	println(first().names[u8]())
	println(second().names[u8]())
}
