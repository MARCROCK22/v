module main



pub struct Box {
pub:
	k int
	v [3]int = [3]int{init: index * 2}
}



fn main() {
	println(Box{}.v)
}
