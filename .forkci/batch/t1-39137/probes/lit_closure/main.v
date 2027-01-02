const saved = [1, 2]!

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
