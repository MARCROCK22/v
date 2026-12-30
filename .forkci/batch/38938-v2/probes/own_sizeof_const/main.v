const sz = sizeof(int) + 1

enum Level {
	a = sz
	b
}

fn main() {
	println(int(Level.b) - int(Level.a))
}
