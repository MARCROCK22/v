import m



fn main() {
	b := m.Box{}
	println("${b.cb()} ${b.a} ${b.b} ${b.c} ${b.d}")
	c := m.Box{cb: fn () int {
		return 9
	}}
	println("${c.cb()} ${c.a} ${c.b} ${c.c} ${c.d}")
}
