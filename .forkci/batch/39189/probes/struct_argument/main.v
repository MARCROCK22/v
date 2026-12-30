import calc

fn main() {
	t := spawn calc.size(calc.Box{ n: 3, name: 'abc' })
	println(t.wait())
}
