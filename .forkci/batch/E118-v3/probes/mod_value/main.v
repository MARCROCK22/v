import calc

fn main() {
	calc.run()
	mut a := [1]
	x := calc.act(mut a, 2)
	println(x + calc.act(mut a, 3))
	println(a)
}
