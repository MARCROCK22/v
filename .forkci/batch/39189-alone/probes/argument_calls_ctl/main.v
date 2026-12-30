import calc

fn main() {
	t := spawn calc.inc(calc.inc(1))
	println(t.wait())
}
