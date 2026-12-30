import calc

fn main() {
	a := spawn calc.show(1)
	b := spawn calc.show('x')
	println('${a.wait()} ${b.wait()}')
}
