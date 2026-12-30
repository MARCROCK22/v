pub struct Box {
pub mut:
	k int
	v [2][]int = [2][]int{}
}

fn main() {
	mut b := Box{}
	b.v[0] << 4
	println(b.v[0])
	println(b.v[1].len)
}
