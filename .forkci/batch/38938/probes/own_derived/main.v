const base = 10

const size = base + 1
const other = size * 2

enum Level {
	a = size
	b = other
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
