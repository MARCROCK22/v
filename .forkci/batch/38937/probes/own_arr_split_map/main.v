module main

const nums = [8, 9]

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v []int = '1,2'.split(',').map(it.int())
}



fn main() {
	println(Box{}.v)
}
