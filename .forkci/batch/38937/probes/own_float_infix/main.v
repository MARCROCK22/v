module main

const size = 3

pub struct Box {
pub:
	k int
	v f64 = 1.5 * 2 + size
}



fn main() {
	println(Box{}.v)
}
