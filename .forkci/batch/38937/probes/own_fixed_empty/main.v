module main



pub struct Box {
pub:
	k int
	v [2]int = [2]int{}
}



fn main() {
	println(Box{}.v)
}
