const saved = [1, 2]!

fn maybe() ?[2]int {
	return saved
}

fn main() {
	if x := maybe() {
		println(x)
	}
	y := maybe() or { saved }
	println(y)
}
