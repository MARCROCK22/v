module main

import other

struct Node {
	n int
}

fn at(limit voidptr) &Node {
	return unsafe { &Node(limit) }
}

fn from(limit u64) &Node {
	return unsafe { &Node(limit) }
}

fn main() {
	node := &Node{7}
	println(at(node).n)
	println(from(u64(voidptr(node))).n)
	println(other.get())
}
