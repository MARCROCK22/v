import m

struct Mine {
	b m.Box
}

fn main() {
	b := m.Box{}
	println((b.v as int))
	c := Mine{}.b
	println((c.v as int))
}
