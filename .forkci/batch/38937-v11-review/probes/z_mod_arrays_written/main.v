import m

fn main() {
	mut b := m.Box{}
	b.v[0] << 4
	println(b.v)
}
