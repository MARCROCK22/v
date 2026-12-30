module main

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v fn (int) int = twice
}



fn main() {
	println(Box{}.v(2))
}
