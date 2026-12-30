import m

enum Level {
	a = m.size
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
