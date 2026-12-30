import calc

fn main() {
	mut a := [1]
	inc := calc.inc
	inc(mut a)
	calc.add_mut(mut a)
	println(a)
}
