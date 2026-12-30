import m

fn main() {
	b := m.Box{}
	println((b.n['a'] or { panic('no a') }).get())
}
