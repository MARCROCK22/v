import calc

fn main() {
	t := spawn calc.box.grow(1)
	println(t.wait())
}
