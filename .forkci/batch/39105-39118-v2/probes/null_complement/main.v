struct Node {
	x int
}

fn main() {
	p := &Node(u64(~u8(0)) + 1)
	println(u64(p))
}
