pub struct Box {
pub mut:
	k int
	v [][]int = [][]int{len: 2}
}

fn main() {
	mut b := Box{}
	b.v[0] << 4
	println(b.v)
}
