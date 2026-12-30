const minus = -7
const both = 5 - -7
const size = [2 - -1]int{}

enum E {
	low  = -3
	high = 4
}

fn main() {
	a := 5
	println(a - minus)
	println(both)
	println(a - -minus)
	println(-minus)
	println(a - int(E.low))
	println(int(E.high))
	println(size)
}
