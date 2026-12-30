struct Node {
	x int
}

const base = u8(200)

fn main() {
	p := unsafe { &Node(u64(base) + 1) }
	q := unsafe { &Node(u64(base + base)) }
	r := unsafe { &Node(u64(~u32(0)) + 1) }
	println(u64(p))
	println(u64(q))
	println(u64(r))
}
