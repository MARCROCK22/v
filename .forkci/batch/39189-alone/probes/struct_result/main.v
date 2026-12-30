import calc

fn main() {
	t := spawn calc.make(5)
	b := t.wait()
	println('${b.name} ${b.n}')
}
