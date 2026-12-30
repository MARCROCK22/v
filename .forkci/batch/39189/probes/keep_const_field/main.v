import calc

fn main() {
	t := spawn calc.box.inc(1)
	println(t.wait())
}
