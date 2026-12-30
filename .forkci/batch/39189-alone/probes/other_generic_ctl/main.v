import calc

fn main() {
	t := spawn calc.same(3)
	println(t.wait())
}
