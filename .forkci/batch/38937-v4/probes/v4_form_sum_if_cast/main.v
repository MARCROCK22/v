import m

struct Mine {
	b m.Box
}

fn main() {
	b := m.Box{}
	println(b.v is m.Point)
	c := Mine{}.b
	println(c.v is m.Point)
}
