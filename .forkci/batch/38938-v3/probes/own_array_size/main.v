const size = 4

enum Level {
	a = size
}

const n = int(Level.a)

fn main() {
	x := [n]int{}
	println(x.len)
	y := [int(Level.a)]int{}
	println(y.len)
}
