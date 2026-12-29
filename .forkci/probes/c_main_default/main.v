module main

import m


const q = [1, 2, 3]

struct Mine {
	n int = q.len
}

fn main() {
	println(m.mk[Mine]().n)
}
