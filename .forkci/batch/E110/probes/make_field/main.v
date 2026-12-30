import m

struct Mine {
	box m.Box
}

fn main() {
	first := fn () int {
		return 99
	}
	println(Mine{}.box.n)
	println(first())
}
