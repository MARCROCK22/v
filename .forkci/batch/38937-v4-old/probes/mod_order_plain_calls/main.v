import m



fn main() {
	b := m.Box{}
	println(m.log())
	println("${b.a} ${b.b} ${b.c}")
	_ := m.Box{b: m.next("z")}
	println(m.log())
}
