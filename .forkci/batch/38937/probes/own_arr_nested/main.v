module main



pub struct Box {
pub:
	k int
	v [][]int = [[1], [2, 3]]
}



fn main() {
	println(Box{}.v)
}
