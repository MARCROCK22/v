module main

fn make(k int) fn (int) int {
	return fn [k] (n int) int {
		return n + k
	}
}

pub struct Box {
pub:
	k int
	v fn (int) int = make(3)
}



fn main() {
	println(Box{}.v(2))
}
