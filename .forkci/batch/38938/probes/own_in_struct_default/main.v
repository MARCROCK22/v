const size = 4

enum Level {
	z
	a = size
}

struct Has {
	l Level = .a
}

fn main() {
	println(int(Has{}.l))
}
