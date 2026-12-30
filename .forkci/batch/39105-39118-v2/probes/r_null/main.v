struct Node {
	x int
}

const half = u8(128)
const low = i8(-56)
const minus = -1

fn main() {
	_ = &Node(0) // zero
	_ = &Node(1 - 1) // difference 0
	_ = &Node(u64(half + half)) // accepted as before: named, wraps to 0
	_ = &Node(u64(u8(128) + u8(128))) // accepted as before: program of the PR text, wraps to 0
	_ = &Node(u64(u32(4294967295) + u32(1))) // accepted as before: u32, wraps to 0
	_ = &Node(u64(5 / -1)) // not null: 5 / -1
	_ = &Node(u64(5 / minus)) // not null: 5 / minus
	_ = &Node(u64(-1 % 5)) // not null: -1 % 5
	_ = &Node(u64(low) - 200) // not null: low - 200
	_ = &Node(voidptr(7 / -2)) // not null: voidptr of 7 / -2
	_ = &Node(voidptr(-1 % 5)) // not null: voidptr of -1 % 5
	_ = &Node(u64(~u8(0)) + 1) // not null: 256
	_ = &Node(u64(~u32(0)) + 1) // not null: 4294967296
}
