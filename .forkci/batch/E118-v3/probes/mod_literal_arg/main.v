import calc

fn main() {
	calc.run()
	mut a := [1]
	calc.act(mut a, 2)
	calc.act(mut a, 1 + 2)
	println(a)
}
