import m

struct Mine {
	b m.Box
}

fn main() {
	b := m.Box{}
	println((b.v or { panic("none") }).x)
	c := Mine{}.b
	println((c.v or { panic("none") }).x)
}
