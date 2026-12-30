import m

enum Level {
	a = m.size
	b
}

fn main() {
	l := Level.b
	println(match l {
		.a { "a" }
		.b { "b" }
	})
	println(l)
	println(Level.a < Level.b)
	println("${Level.a} ${int(Level.a)}")
}
