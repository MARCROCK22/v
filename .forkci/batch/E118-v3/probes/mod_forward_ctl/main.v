import calc

fn main() {
	calc.run()
	act := calc.act
	f := fn (mut n []int) {
		act(mut n, 4)
	}
	mut a := [1]
	f(mut a)
	println(a)
}
