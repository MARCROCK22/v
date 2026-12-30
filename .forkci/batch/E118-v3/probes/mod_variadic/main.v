import calc

fn main() {
	calc.run()
	mut a := [1]
	calc.act(mut a, 5, 6)
	calc.act(mut a)
	println(a)
}
