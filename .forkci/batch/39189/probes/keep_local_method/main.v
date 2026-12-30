import calc

fn main() {
	b := calc.Box{
		n: 3
	}
	t := spawn b.grow(1)
	println(t.wait())
}
