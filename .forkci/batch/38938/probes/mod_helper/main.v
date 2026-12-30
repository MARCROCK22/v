import m

comptime fn twice(n int) int {
	k := n * m.size
	return k + m.size
}

enum Level {
	a = twice(3)
	b = twice(m.size)
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
