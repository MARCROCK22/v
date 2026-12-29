module main

import m


fn main() {
	items := ["x"]
	println(m.Box{}.n)
	println(items.len)
	conf := 3
	println(m.Box{k: conf}.n)
}
