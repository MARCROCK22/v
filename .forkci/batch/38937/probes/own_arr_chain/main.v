module main

const nums = [8, 9]

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v []int = [3, 1, 2].filter(it > 1).map(it * 2).sorted()
}



fn main() {
	println(Box{}.v)
}
