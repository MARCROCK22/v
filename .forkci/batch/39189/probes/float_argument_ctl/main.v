import calc

fn main() {
	t := spawn calc.half(3)
	println(t.wait())
}
