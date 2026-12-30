struct Node {
	x int
}

const half = u8(128)
const zero = half + half
const below = i8(100) + i8(100)

fn main() {
	p := unsafe { &Node(u64(half + half)) }
	println(voidptr(p))
}
