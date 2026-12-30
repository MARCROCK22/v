import m

fn main() {
	a := m.Box{}
	b := m.Box{ n: m.Mode.off }
	c := m.Box{}
	println([a.n.get(), b.n.get(), c.n.get()])
}
