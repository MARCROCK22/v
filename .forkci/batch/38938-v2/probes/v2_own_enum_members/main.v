enum Src {
	x = 7
	y
}

@[flag]
enum Perm {
	a
	b
}

const size = int(Src.y)
const bits = int(Perm.b)
const kind = Src.x
const more = size + int(Src.x)

enum Level {
	a = size
	b = bits
	c = int(kind)
	d = more
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
	println(int(Level.d))
}
