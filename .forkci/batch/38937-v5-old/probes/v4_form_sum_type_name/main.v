import m

struct Mine {
	b m.Box
}

fn main() {
	b := m.Box{}
	println(b.v.all_after("."))
	c := Mine{}.b
	println(c.v.all_after("."))
}
