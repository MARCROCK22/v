pub struct Box {
pub mut:
	k int
	v [2]map[string]int = [2]map[string]int{}
}

fn main() {
	mut b := Box{}
	b.v[1]['a'] = 3
	println(b.v[1]['a'])
	println(b.v[0].len)
}
