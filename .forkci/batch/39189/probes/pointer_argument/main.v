import calc

fn main() {
	b := &calc.Box{
		n: 4
	}
	t := spawn calc.size(b)
	println(t.wait())
}
