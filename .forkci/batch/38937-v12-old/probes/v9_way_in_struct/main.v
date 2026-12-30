import m

struct Mine {
	box m.Box
}

fn main() {
	println(Mine{}.box.n.get())
}
