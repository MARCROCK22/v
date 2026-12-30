import m

struct Mine {
	b m.Box
}

fn main() {
	b := m.Box{}
	println(b.v)
	c := Mine{}.b
	println(c.v)
}
