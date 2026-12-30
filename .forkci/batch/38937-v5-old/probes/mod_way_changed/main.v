import m



fn main() {
	mut a := m.Box{}
	mut b := m.Box{}
	a.b[0] = 9
	a.a[0] = 9
	println(a.s())
	println(b.s())
	b.b << 1
	println(b.b)
	println(m.Box{}.b)
}
