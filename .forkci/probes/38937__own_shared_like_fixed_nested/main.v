module main



pub struct Box {
pub:
	k int
	v [2][2]int = [2][2]int{init: [2]int{init: 4}}
}



fn main() {
	println(Box{}.v)
}
