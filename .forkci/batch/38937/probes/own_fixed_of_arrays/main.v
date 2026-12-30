module main



pub struct Box {
pub:
	k int
	v [2][]int = [2][]int{}
}



fn main() {
	mut b := Box{}
	mut v := b.v
	v[1] << 5
	println(v)
}
