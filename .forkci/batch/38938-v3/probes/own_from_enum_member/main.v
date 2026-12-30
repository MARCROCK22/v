enum Src {
	x = 7
	y
}

const size = int(Src.y)

enum Level {
	a = size
	b = int(Src.x)
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
