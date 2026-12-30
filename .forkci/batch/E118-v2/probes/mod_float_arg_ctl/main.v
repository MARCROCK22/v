import calc

fn main() {
	calc.run()
	act := calc.act
	mut a := [1.5]
	act(mut a, 3)
	println(a)
}
