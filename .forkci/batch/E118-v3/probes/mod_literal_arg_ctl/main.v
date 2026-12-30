import calc

fn main() {
	calc.run()
	act := calc.act
	mut a := [1]
	act(mut a, 2)
	act(mut a, 1 + 2)
	println(a)
}
