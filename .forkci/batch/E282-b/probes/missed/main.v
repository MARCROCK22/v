module main

import a
import y.b

fn show(v b.Box[int]) int {
	return v.value
}

fn main() {
	println(a.make(7).value)
}
