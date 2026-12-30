import m



fn main() {
	b := m.Box{a: [7, 8]!, b: [5]}
	println("${b.a} ${b.b} ${b.s}")
	c := m.Box{...b, s: "x"}
	println("${c.a} ${c.b} ${c.s}")
	d := m.Box{...b, a: [1, 1]!}
	println("${d.a} ${d.b} ${d.s}")
}
