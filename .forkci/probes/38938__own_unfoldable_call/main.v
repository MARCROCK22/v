const size = four()

fn four() int {
	return 4
}

enum Level {
	a = size
}

fn main() {
	println(int(Level.a))
}
