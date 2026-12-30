module main



pub struct Box {
pub:
	k int
	v map[string]int = map[string]int{}
}



fn main() {
	println(Box{}.v)
}
