import calc

fn main() {
	calc.run()
	act := calc.act
	mut a := [1]
	x := act(mut a, 2)
	println(x + act(mut a, 3))
	println(a)
}
