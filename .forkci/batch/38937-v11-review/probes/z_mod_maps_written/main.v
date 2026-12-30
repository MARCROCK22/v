import m

fn main() {
	mut b := m.Box{}
	b.v[0]['a'] = 3
	println(b.v[0]['a'])
	println(b.v[1].len)
}
