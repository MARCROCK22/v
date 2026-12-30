module main



pub struct Box {
pub:
	k int
	v []int = []int{cap: 9}
}



fn main() {
	b := Box{}
	println("${b.v.len} ${b.v.cap >= 9}")
}
