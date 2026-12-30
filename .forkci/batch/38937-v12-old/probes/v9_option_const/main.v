import m

fn main() {
	b := m.Box{}
	println((b.n or { panic('none') }).get())
}
