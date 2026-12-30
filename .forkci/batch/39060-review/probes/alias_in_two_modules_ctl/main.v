module main

import one
import two

fn first() one.Holder[int, string] {
	return one.Holder[int, string]{}
}

fn second() two.Holder[string, int] {
	return two.Holder[string, int]{}
}

fn main() {
	a := first()
	b := second()
	println(a.names[bool]())
	println(b.names[bool]())
	println(first().names[u8]())
	println(second().names[u8]())
}
