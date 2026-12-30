import m



fn main() {
	h := m.HasS{}
	println(h.a.s())
	println(h.b.s())
	x := m.S(m.Box{})
	println(x.s())
}
