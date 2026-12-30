import m

enum Level {
	a = m.size
}

const n = int(Level.a) + 1

fn main() {
	println(n)
}
