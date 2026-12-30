import m



fn main() {
	b := m.Box{}
	println("${b.a} ${b.s}")
	c := m.Box{a: [1, 2]!}
	println("${c.a} ${c.s}")
}
