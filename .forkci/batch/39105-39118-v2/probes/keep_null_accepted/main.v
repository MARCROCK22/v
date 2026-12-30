struct Node {
	x int
}

const base = u8(200)

fn main() {
	p := &Node(u64(base) + 1)
	q := &Node(u64(base + base))
	r := &Node(u64(~u32(0)) + 1)
	println(u64(p))
	println(u64(q))
	println(u64(r))
}
