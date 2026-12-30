import deep.calc

fn main() {
	t := spawn calc.inc(1)
	println(t.wait())
}
