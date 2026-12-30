import m

struct Mine {
	b m.Box
}

fn main() {
	b := m.Box{}
	println(b.v or { 0 })
	c := Mine{}.b
	println(c.v or { 0 })
}
