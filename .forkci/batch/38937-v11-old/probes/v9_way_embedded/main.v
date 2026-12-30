import m

struct Mine {
	m.Box
}

fn main() {
	println(Mine{}.n.get())
}
