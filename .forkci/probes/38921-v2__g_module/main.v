module main

import other

fn need(s string) string {
	return s
}

fn show[T](x T) {
	println(other.same(x))
	println(need(other.same(x).str()))
	println('${other.same(x)}')
}

fn main() {
	show('s')
	show(1.5)
	show(true)
}
