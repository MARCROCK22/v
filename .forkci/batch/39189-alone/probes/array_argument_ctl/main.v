import calc

fn main() {
	t := spawn calc.total([1, 2, 3])
	println(t.wait())
}
