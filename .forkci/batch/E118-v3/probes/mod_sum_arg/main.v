import calc

fn main() {
	calc.run()
	mut a := ['x']
	calc.act(mut a, 2)
	calc.act(mut a, 'y')
	println(a)
}
