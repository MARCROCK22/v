import calc

fn main() {
	t := spawn calc.describe(2, 'm')
	println(t.wait())
}
