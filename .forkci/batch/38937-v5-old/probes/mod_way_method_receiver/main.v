import m



fn main() {
	println(m.Box{}.c)
	mut b := m.Box{}
	println(b.inc())
	println(b.s())
	println(m.Box{} == m.Box{})
	x := [m.Box{}].map(it.s())
	println(x)
}
