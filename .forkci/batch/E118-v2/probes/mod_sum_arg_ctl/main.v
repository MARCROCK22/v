import calc

fn main() {
	calc.run()
	act := calc.act
	mut a := ['x']
	act(mut a, 2)
	act(mut a, 'y')
	println(a)
}
