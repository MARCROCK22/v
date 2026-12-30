import m

fn main() {
	mut b := m.Box{}
	b.v[1]['a'] = 3
	println(b.v[1]['a'])
	println(b.v[0].len)
}
