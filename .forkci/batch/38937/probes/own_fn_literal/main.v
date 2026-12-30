module main

const size = 3

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		return n + size
	}
}



fn main() {
	println(Box{}.v(2))
}
