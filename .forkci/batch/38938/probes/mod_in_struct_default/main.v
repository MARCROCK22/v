import m

enum Level {
	z
	a = m.size
}

struct Has {
	l Level = .a
}

fn main() {
	println(int(Has{}.l))
}
