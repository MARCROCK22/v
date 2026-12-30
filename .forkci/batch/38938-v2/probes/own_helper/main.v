const size = 4

comptime fn twice(n int) int {
	k := n * size
	return k + size
}

enum Level {
	a = twice(3)
	b = twice(size)
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
