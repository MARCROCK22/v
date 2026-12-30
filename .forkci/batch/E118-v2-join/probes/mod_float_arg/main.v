import calc

fn main() {
	calc.run()
	mut a := [1.5]
	calc.act(mut a, 3)
	println(a)
}
