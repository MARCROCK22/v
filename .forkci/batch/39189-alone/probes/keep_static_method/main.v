import calc

fn main() {
	t := spawn calc.Box.start(1)
	println(t.wait())
}
