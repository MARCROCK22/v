import m

enum Level {
	a = m.size
	b
}

@[flag]
enum Perm {
	a
	b = m.size
}

fn main() {
	println(int(Level.b))
	println(Perm.a | .b)
}
