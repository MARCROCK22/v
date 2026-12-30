import calc

fn main() {
	calc.run()
	f := fn (mut n []int) {
		calc.act(mut n, 4)
	}
	mut a := [1]
	f(mut a)
	println(a)
}
