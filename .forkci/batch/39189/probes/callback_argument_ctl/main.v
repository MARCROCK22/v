import calc

fn double(n int) int {
	return n * 2
}

fn main() {
	t := spawn calc.apply(double, 5)
	println(t.wait())
}
