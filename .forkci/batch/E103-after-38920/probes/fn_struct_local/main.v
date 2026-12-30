import m

struct Local {
	n int
}

fn main() {
	first := Local{7}
	println(m.draw())
	println(first.n)
}
