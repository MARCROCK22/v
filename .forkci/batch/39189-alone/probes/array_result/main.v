import calc

fn main() {
	t := spawn calc.twice(3)
	println(t.wait())
}
