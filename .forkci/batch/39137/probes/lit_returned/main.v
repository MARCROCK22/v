const saved = [1, 2]!

fn again() [2]int {
	return saved
}

fn main() {
	println(again())
	x := again()
	println(x[1])
}
