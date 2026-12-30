module main

import lib

struct Loop {
	n int
}

fn main() {
	arr := [Loop{1}, Loop{2}]!
	println(lib.first(arr)[1].n)
	$if a ? { println(lib.list(arr)[0][1].n) }
	$if b ? { println(lib.box(arr).v[1].n) }
}
