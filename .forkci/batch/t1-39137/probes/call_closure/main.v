const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	f := fn () {
		println(saved)
	}
	f()
	x := saved
	g := fn [x] () {
		println(x)
	}
	g()
}
