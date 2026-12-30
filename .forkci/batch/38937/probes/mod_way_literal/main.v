import m



fn main() {
	println(m.Box{}.s())
	println(m.Box{k: 1}.s())
	println((&m.Box{k: 2}).s())
	b := m.Box{c: 1}
	println(b.s())
}
