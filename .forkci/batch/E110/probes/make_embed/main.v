import m

struct Mine {
	m.Box
}

fn main() {
	first := fn () int {
		return 99
	}
	println(Mine{}.n)
	println(first())
}
