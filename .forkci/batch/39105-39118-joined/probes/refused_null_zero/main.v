struct Node {
	x int
}

fn main() {
	p := unsafe { &Node(u64(0)) }
	println(voidptr(p))
}
