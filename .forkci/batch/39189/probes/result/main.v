import calc

fn main() {
	a := spawn calc.checked(1)
	b := spawn calc.checked(-1)
	x := a.wait() or { -1 }
	y := b.wait() or { -2 }
	println('${x} ${y}')
}
