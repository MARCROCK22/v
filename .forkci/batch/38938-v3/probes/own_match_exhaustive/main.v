const size = 4

enum Level {
	a = size
	b
}

fn main() {
	l := Level.b
	println(match l {
		.a { "a" }
		.b { "b" }
	})
	println(l)
	println("${Level.a} ${int(Level.a)}")
}
