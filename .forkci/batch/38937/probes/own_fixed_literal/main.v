module main



pub struct Box {
pub:
	k int
	v [2]int = [1, 2]!
}



fn main() {
	println(Box{}.v)
}
