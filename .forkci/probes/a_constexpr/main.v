module main

import m

const total = (m).size + 1
const size = (m).size

struct Box {
	n int = (m).size
}

enum Level {
	a = (m).size
}

fn main() {
	println(total)
	println(Box{}.n)
	arr := [size]int{}
	println(arr.len)
	println(int(Level.a))
}
