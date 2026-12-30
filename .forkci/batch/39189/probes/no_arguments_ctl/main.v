import calc

fn main() {
	t := spawn calc.seven()
	println(t.wait())
}
