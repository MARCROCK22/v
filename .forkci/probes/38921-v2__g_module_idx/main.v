module main

import other

fn show[T](x T) {
	a := ['a', 'b']
	println(other.same(a)[1])
}

fn main() {
	println(other.same('w'))
	show(1.5)
}
