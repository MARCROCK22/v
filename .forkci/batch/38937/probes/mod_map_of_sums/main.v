import m



fn main() {
	b := m.Box{}
	x := b.v['b'] or { panic('no') }
	println(x is m.Square)
}
