import m

struct Mine {
	b m.Box
}

fn main() {
	b := m.Box{}
	println((b.v as m.Point).x)
	c := Mine{}.b
	println((c.v as m.Point).x)
}
