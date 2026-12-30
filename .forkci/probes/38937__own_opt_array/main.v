module main



pub struct Box {
pub:
	k int
	v ?[]int = [1, 2].map(it + 1)
}



fn main() {
	println(Box{}.v or { []int{} })
}
