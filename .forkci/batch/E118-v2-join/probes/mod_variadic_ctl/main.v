import calc

fn main() {
	calc.run()
	act := calc.act
	mut a := [1]
	act(mut a, 5, 6)
	act(mut a)
	println(a)
}
