import m

struct Local {
	n int
}

fn (first Local) show() int {
	return m.draw() + first.n
}

fn main() {
	println(Local{7}.show())
}
