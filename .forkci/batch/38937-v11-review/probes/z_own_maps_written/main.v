pub struct Box {
pub mut:
	k int
	v []map[string]int = []map[string]int{len: 2}
}

fn main() {
	mut b := Box{}
	b.v[0]['a'] = 3
	println(b.v[0]['a'])
	println(b.v[1].len)
}
