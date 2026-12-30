import m



fn main() {
	mut b := m.Box{}
	mut v := b.v
	v[1] << 5
	println(v)
}
