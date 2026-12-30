import m

fn main() {
	b := m.Box{}
	println(b.n.map(it.get()))
}
