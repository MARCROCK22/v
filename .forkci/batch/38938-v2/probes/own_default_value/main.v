const size = 4

enum Level {
	a = size
	b
}

struct Has {
	l Level
}

fn main() {
	println(int(Has{}.l))
	x := []Level{len: 1}
	println(int(x[0]))
	y := [2]Level{}
	println(int(y[1]))
}
