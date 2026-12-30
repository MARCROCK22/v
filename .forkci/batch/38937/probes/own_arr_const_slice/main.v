module main

const nums = [8, 9]

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v []int = nums[..1]
}



fn main() {
	println(Box{}.v)
}
