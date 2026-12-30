module main

__global glob = 7

pub struct Box {
pub:
	k int
	v int = glob + 1
}



fn main() {
	println(Box{}.v)
}
