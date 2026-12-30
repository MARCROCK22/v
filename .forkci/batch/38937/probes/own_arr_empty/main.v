module main



pub struct Box {
pub:
	k int
	v []int = []int{}
}



fn main() {
	println(Box{}.v)
}
