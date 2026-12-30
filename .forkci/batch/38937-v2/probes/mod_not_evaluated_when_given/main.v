import m



fn main() {
	b := m.Box{a: 1, b: [2]}
	println(m.log())
	println("${b.a} ${b.b}")
	if false {
		_ := m.Box{}
	}
	println(m.log())
}
