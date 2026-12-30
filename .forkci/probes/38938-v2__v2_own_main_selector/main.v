const size = 4
const twice = size * 2

enum Level {
	a = main.size
	b = main.twice + 1
	c = size | 3
}

@[flag]
enum Perm {
	x
	y = main.size
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
	println(int(Perm.y))
}
