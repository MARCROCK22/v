import m

enum Level {
	e_top = m.top
}

fn main() {
	println("${int(Level.e_top)} ${int(Level.e_top) == int(m.top)}")
}
